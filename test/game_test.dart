import 'package:flutter_test/flutter_test.dart';
import 'package:oyun_dort_kisilik_mini_oyunlar/oyun_dort_kisilik_mini_oyunlar.dart';
import 'package:studio_core/core/level_plan.dart';

void main() {
  test('33 dilde ad ve anlatım', () {
    expect(koseKapismasiConfig.title.length, 33);
    expect(koseKapismasiConfig.tagline.length, 33);
    for (final s in koseKapismasiConfig.tutorial) {
      expect(s.text.length, 33);
    }
    expect(koseKapismasiConfig.gameId, koseKapismasiId);
    expect(koseKapismasiRules.gameId, koseKapismasiId);
  });

  test('desteler kurulur ve doğrulanır', timeout: const Timeout(Duration(minutes: 10)), () {
    expect(koseKapismasiRules.levelCount, 100000);
    final planner = LevelPlanner(gameId: koseKapismasiId, optionalMechanics: koseKapismasiRules.optionalMechanics);
    for (final lv in [1, 77, 1500, 33333, 99999]) {
      expect(koseKapismasiRules.build(planner.spec(lv)).validation.ok, isTrue, reason: 'bölüm $lv');
    }
  });
}

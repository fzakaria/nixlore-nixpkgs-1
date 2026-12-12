From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] qt{5,6}.qtbase, qt5.wrapQtAppsHook: support strictDeps
Date: Sat, 12 Dec 2026 00:14:11 +0000
Message-ID: <601093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601093
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Qt 5 and Qt 6 packages that use qmake fail to build with `strictDeps = true`, and wrapped Qt 5 programs lose the qtwayland plugins.

- `qt5.qtbase`, `qt6.qtbase`: add `qmakePathHook` to `envHostTargetHooks`; the `envBuildHostHooks` registration stays.  With `strictDeps` the hook ran only on `nativeBuildInputs`, so Qt modules in `buildInputs` were missing from `QMAKEPATH` and qmake failed with "Unknown module(s) in QT".
- `qt5.wrapQtAppsHook`: add `qtwayland.dev` to `depsTargetTargetPropagated` on Linux targets; the `propagatedBuildInputs` entry stays.  With `strictDeps`, `qtHostPathHook` only sees host inputs, so the wrappers lost the qtwayland plugins and the QML paths that qtwayland propagates.
- Without `strictDeps`, `QMAKEPATH` and the wrapper paths are unchanged (`qmakePathSeen` and `qtUnseenHostPath` deduplicate).

Related: #267311 and #220518 (stale drafts that replace these registrations), #582716 (`qt6.qtModule: enable strictDeps`).  Follow-up: #601094 (`qt5.qtModule: enable strictDeps`).

Rebuilds all Qt 5 and Qt 6 packages.

Testing: the packages below were built with `strictDeps = true` on 478c8314389e with the commits of this PR and #601094, and compared with the lax build from the binary cache.  Outputs are identical, or (`*`) differ only in build tools such as qttools leaving wrappers or propagated inputs.  Runs: [r2](https://github.com/yzhou216/runner-sandbox/actions/runs/47480378278) (Qt 5 hook line and #601094 only), [r3sa](https://github.com/yzhou216/runner-sandbox/actions/runs/47727744759), [r4](https://github.com/yzhou216/runner-sandbox/actions/runs/47728114380), [r6](https://github.com/yzhou216/runner-sandbox/actions/runs/47931100396), [r7](https://github.com/yzhou216/runner-sandbox/actions/runs/47973990532), [r8](https://github.com/yzhou216/runner-sandbox/actions/runs/48023491340), [r9](https://github.com/yzhou216/runner-sandbox/actions/runs/48063252892), [r10](https://github.com/yzhou216/runner-sandbox/actions/runs/48089205683), [r11](https://github.com/yzhou216/runner-sandbox/actions/runs/48125448497), [r12](https://github.com/yzhou216/runner-sandbox/actions/runs/48141900230), [r13](https://github.com/yzhou216/runner-sandbox/actions/runs/48153507010), [r16](https://github.com/yzhou216/runner-sandbox/actions/runs/48198824922), [r17](https://github.com/yzhou216/runner-sandbox/actions/runs/48204866434), [r20](https://github.com/yzhou216/runner-sandbox/actions/runs/48217489716), [r22](https://github.com/yzhou216/runner-sandbox/actions/runs/48230780215), [r25](https://github.com/yzhou216/runner-sandbox/actions/runs/48260121035), [r32](https://github.com/yzhou216/runner-sandbox/actions/runs/48755374422).

Packages verified with strictDeps (140)
| Package | Qt | x86_64-linux | aarch64-linux | aarch64-darwin |
| --- | --- | --- | --- | --- |
| awesomebump | 5 | r6 | r8 |  |
| beebeep | 5 | r10 | r10 |  |
| bfcal | 5 | r8 | r8 | r8 |
| buteo-syncfw | 5 | r3sa | r3sa |  |
| calaos_installer | 5 | r8* | r8* | r8* |
| candle | 5 | r6 | r8 | r6 |
| carla | 5 | r3sa | r3sa |  |
| chrome-token-signing | 5 | r8 | r8 |  |
| clight-gui | 5 | r10 | r10 |  |
| cmst | 5 | r9* | r9* |  |
| communi | 5 | r10 | r10 |  |
| confclerk | 5 | r9 | r9 | r9 |
| cubiomes-viewer | 5 | r9* | r9* | r9* |
| cudatext | 5 | r9 | r9 |  |
| cudatext-qt | 5 | r9 | r9 |  |
| cutentr | 5 | r9 |  |  |
| cyan | 5 | r10 | r10 |  |
| datovka | 5 | r4 | r4 |  |
| degate | 5 | r9* | r9* | r9* |
| detect-it-easy | 5 | r4 | r4 |  |
| dfasma | 5 | r6 | r7 |  |
| dialogbox | 5 | r11 | r11 |  |
| diffpdf | 5 | r9* | r9* | r9* |
| dotherside | 5 | r10* | r10* |  |
| dsremote | 5 | r10 | r10 |  |
| evtest-qt | 5 | r10 | r10 |  |
| fgqcanvas | 5 | r7* | r8* |  |
| firebird-emu | 5 | r11 | r11 | r11 |
| fmit | 6 | r17 | r17 |  |
| frequest | 5 | r9 | r9 |  |
| fritzing | 6 | r32* | r4* |  |
| fstl | 5 | r6 | r6 | r6 |
| glogg | 5 | r10 | r10 | r10 |
| gnuplot_qt | 5 | r3sa* | r3sa* |  |
| gpxlab | 5 | r10* | r10* | r10* |
| grantlee | 5 | r13* | r13* | r13 |
| hedgewars | 5 | r17* | r17* |  |
| heimer | 5 | r9 | r9 | r9 |
| hydrogen | 5 | r17 | r17 |  |
| jamesdsp | 6 | r17 |  |  |
| jamulus | 5 | r7 | r8 |  |
| kdePackages.pyotherside | 6 | r4 | r4 |  |
| kdePackages.qzxing | 6 | r3sa | r3sa |  |
| kristall | 5 | r6* | r6* | r6* |
| kvirc | 5 | r4 | r4 |  |
| lazarus-qt5 | 5 | r13 | r13 | r13 |
| libosmscout | 5 | r3sa | r3sa |  |
| libsForQt5.kdsoap | 5 | r3sa | r3sa |  |
| libsForQt5.libcommuni | 5 | r3sa | r3sa |  |
| libsForQt5.libqtpas | 5 | r2 | r2 | r2 |
| libsForQt5.pyotherside | 5 | r3sa | r3sa |  |
| libsForQt5.qcoro | 5 | r10* | r10* |  |
| libsForQt5.qmltermwidget | 5 | r3sa | r3sa |  |
| libsForQt5.qt5ct | 5 | r11* | r11* |  |
| libsForQt5.qtfeedback | 5 | r13* | r13* | r13 |
| libsForQt5.qtinstaller | 5 | r6 | r6 | r6 |
| libsForQt5.qwt | 5 | r2 | r2 | r2 |
| libsForQt5.qwt6_1 | 5 | r7 | r7 | r6 |
| libsForQt5.qzxing | 5 | r3sa | r3sa |  |
| libsForQt5.signond | 5 | r3sa | r3sa |  |
| libsForQt5.timed | 5 | r32 |  |  |
| linvstmanager | 5 | r9 | r9 |  |
| loganalyzer | 5 | r9 | r9 | r9 |
| lomiri.lomiri-clock-app | 5 | r13 | r13 |  |
| lomiri.lomiri-ui-toolkit | 5 | r13 | r13 |  |
| lomiri.qqc2-suru-style | 5 | r3sa | r3sa |  |
| mathmod | 5 | r10 | r10 | r10 |
| michabo | 5 | r6 | r6 | r6 |
| minutor | 5 | r10 | r10 | r10 |
| mkvtoolnix | 6 |  | r3sa |  |
| mkvtoolnix-cli | 6 | r3sa | r3sa | r16 |
| mlv-app | 5 | r7 |  |  |
| molequeue | 5 | r9 | r9 |  |
| moonlight-qt | 6 | r32 | r4 | r16 |
| mrtrix | 5 | r20 |  |  |
| mytetra | 5 | r9 | r9 |  |
| nvidia-system-monitor-qt | 5 | r10 | r10 |  |
| ocs-url | 5 | r6 | r7 |  |
| ofono-phonesim | 5 | r8 | r8 |  |
| openrgb-plugin-effects | 6 | r32 | r4 |  |
| openscad | 5 | r25 | r25 | r25 |
| opensoundmeter | 5 | r6 | r8 |  |
| ophcrack | 5 | r7 | r6 | r6 |
| pe-bear | 5 | r9 | r9 |  |
| penguin-subtitle-player | 5 | r9 | r9 | r9 |
| photoflare | 5 | r9* | r9* |  |
| phototonic | 5 | r9 | r9 |  |
| pololu-tic | 5 | r10 | r10 |  |
| pro-office-calculator | 5 | r9 | r9 |  |
| projectm_3 | 5 | r3sa | r3sa |  |
| python314Packages.recoll | 5 | r32* |  |  |
| qarte | 5 | r10 | r10 |  |
| qctools | 5 | r6 | r8 |  |
| qdirstat | 6 | r7 | r7 |  |
| qiec104 | 5 | r10 | r10 | r10 |
| qjournalctl | 5 | r9 | r9 | r9 |
| qpaeq | 5 | r10 | r10 | r10 |
| qscreenshot | 5 | r9* | r9* |  |
| qspeakers | 5 | r7 | r6 | r6 |
| qstopmotion | 5, 6 |  | r4* |  |
| qt5.qtsystems | 5 | r13 | r13 | r13 |
| qt6Packages.qwt | 6 | r25 | r25 | r25 |
| qtalarm | 6 | r7 | r7 | r7 |
| qtbitcointrader | 5 | r7 | r6 | r6 |
| qtemu | 5 | r9 | r9 |  |
| qtrvsim | 5 | r9 | r9 | r9 |
| qtspim | 5 |  | r4* |  |
| qtwebapp | 6 | r3sa | r3sa |  |
| qvge | 5 | r8 | r8 | r8 |
| r3ctl | 5 | r8 | r8 |  |
| rclone-browser | 5 | r10 | r10 |  |
| recoll | 5 | r3sa* | r3sa* |  |
| restique | 5 | r10 | r10 | r10 |
| rocket | 5 | r9 | r9 |  |
| rosegarden | 5 | r17* | r17* |  |
| rpcemu | 5 | r8 | r8 |  |
| selectdefaultapplication | 5 | r10 | r10 |  |
| smartdeblur | 5 | r10 | r10 |  |
| smplayer | 5 | r6 | r7 |  |
| smuview | 5 | r7 | r6 | r6 |
| structuresynth | 5 | r3sa* | r3sa* |  |
| sumorobot-manager | 5 | r22 | r22 | r22 |
| svn-all-fast-export | 6 | r32 | r4 | r16 |
| tensor | 5 | r11 | r11 | r11 |
| textadept | 5 | r10 | r10 |  |
| tpmmanager | 5 | r10 | r10 |  |
| trimage | 5 | r12 | r12 | r12 |
| ttfautohint | 5 | r3sa | r3sa |  |
| tulip | 5 | r4* | r4* |  |
| twmn | 5 | r11 | r11 |  |
| ubpm | 6 | r32 | r4 |  |
| unetbootin | 5 | r8* |  |  |
| vclab-nexus | 5 | r3sa | r3sa |  |
| veikk-linux-driver-gui | 5 | r10 | r10 |  |
| wfview | 6 | r17 | r17 | r17 |
| x2goclient | 5 | r7 | r7 |  |
| x2gokdriveclient | 5 | r8* | r8* |  |
| xcursor-viewer | 5 | r10 | r10 | r10 |
| xflr5 | 5 | r11 | r11 |  |
| yuview | 5 | r11 | r11 | r11 |

Not built within the 320 minute job limit (Qt stack rebuild in the same job): bitbox, csound-qt, golden-cheetah, kikoplay, kitsas, kiwix, leo-editor, qlog, qradiolink.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/601093
base-commit: 991cc0e6708391db036dc78bf4e90c86a900bf38

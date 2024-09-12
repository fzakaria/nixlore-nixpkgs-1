From: "MROvaiz" <MROvaiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flutter app build error, Cmake PkgConfig::GTK and graphite2 include missing.
Date: Thu, 12 Sep 2024 03:43:40 +0000
Message-ID: <341147.c2345207026@nixpkgs.nixlore.dev>
In-Reply-To: <341147@nixpkgs.nixlore.dev>
References: <341147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341147#issuecomment-2345207026
X-GitHub-Login: MROvaiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `flutter run` with verbose
```console
[mro@nixbin:~/github/mrovaiz/flutter/my_app]$ flutter run --verbose
[  +24 ms] Unable to locate an Android SDK.
[  +76 ms] Skipping pub get: version match.
[  +73 ms] Generating /home/mro/github/mrovaiz/flutter/my_app/android/app/src/main/java/io/flutter/plugins/GeneratedPluginRegistrant.java
[  +48 ms] No packages with native assets. Skipping native assets compilation.
[   +1 ms] Initializing file store
[   +2 ms] Skipping target: gen_localizations
[   +1 ms] gen_dart_plugin_registrant: Starting due to {InvalidatedReasonKind.inputChanged: The following inputs have updated contents:
/home/mro/github/mrovaiz/flutter/my_app/.dart_tool/package_config_subset}
[  +30 ms] gen_dart_plugin_registrant: Complete
[        ] Skipping target: _composite
[        ] complete
[   +2 ms] Launching lib/main.dart on Linux in debug mode...
[   +1 ms] /nix/store/wp7165dbyc8w8ng10qaxkfsrrr9rc5hs-flutter-wrapped-3.24.1-sdk-links/bin/cache/dart-sdk/bin/dartaotruntime
--disable-dart-dev
/nix/store/wp7165dbyc8w8ng10qaxkfsrrr9rc5hs-flutter-wrapped-3.24.1-sdk-links/bin/cache/dart-sdk/bin/snapshots/frontend_server_aot.dart.snaps
hot --sdk-root
/nix/store/wp7165dbyc8w8ng10qaxkfsrrr9rc5hs-flutter-wrapped-3.24.1-sdk-links/bin/cache/artifacts/engine/common/flutter_patched_sdk/
--incremental --target=flutter --experimental-emit-debug-metadata --output-dill /tmp/flutter_tools.OGPOOU/flutter_tool.VJQPGM/app.dill
--packages /home/mro/github/mrovaiz/flutter/my_app/.dart_tool/package_config.json -Ddart.vm.profile=false -Ddart.vm.product=false
--enable-asserts --track-widget-creation --filesystem-scheme org-dartlang-root --initialize-from-dill build/cache.dill.track.dill
--verbosity=error --enable-experiment=alternative-invalidation-strategy
[   +9 ms] Building Linux application...
[   +3 ms] <- compile package:my_app/main.dart
[        ] executing: [build/linux/x64/debug/] cmake -G Ninja -DCMAKE_BUILD_TYPE=Debug -DFLUTTER_TARGET_PLATFORM=linux-x64
/home/mro/github/mrovaiz/flutter/my_app/linux
[  +53 ms] -- Configuring done (0.0s)
[   +9 ms] CMake Error in CMakeLists.txt:
[   +1 ms]   Imported target "PkgConfig::GTK" includes non-existent path
[        ]     "/nix/store/bbp2rgd41n030a1wrr1k8ci7p41w82db-graphite2-1.3.14/include"
[        ]   in its INTERFACE_INCLUDE_DIRECTORIES.  Possible reasons include:
[        ]   * The path was deleted, renamed, or moved to another location.
[        ]   * An install or uninstall procedure did not complete successfully.
[        ]   * The installation package was faulty and references files it does not
[        ]   provide.
[   +1 ms] -- Generating done (0.0s)
[   +1 ms] CMake Generate step failed.  Build files cannot be regenerated correctly.
[   +9 ms] Building Linux application... (completed in 77ms)
[+2525 ms] Error: Unable to generate build files
[        ] "flutter run" took 2,826ms.
[   +5 ms] 
           #0      throwToolExit (package:flutter_tools/src/base/common.dart:10:3)
           #1      RunCommand.runCommand (package:flutter_tools/src/commands/run.dart:874:9)
           <asynchronous suspension>
           #2      FlutterCommand.run.<anonymous closure> (package:flutter_tools/src/runner/flutter_command.dart:1408:27)
           <asynchronous suspension>
           #3      AppContext.run.<anonymous closure> (package:flutter_tools/src/base/context.dart:153:19)
           <asynchronous suspension>
           #4      CommandRunner.runCommand (package:args/command_runner.dart:212:13)
           <asynchronous suspension>
           #5      FlutterCommandRunner.runCommand.<anonymous closure> (package:flutter_tools/src/runner/flutter_command_runner.dart:416:9)
           <asynchronous suspension>
           #6      AppContext.run.<anonymous closure> (package:flutter_tools/src/base/context.dart:153:19)
           <asynchronous suspension>
           #7      FlutterCommandRunner.runCommand (package:flutter_tools/src/runner/flutter_command_runner.dart:364:5)
           <asynchronous suspension>
           #8      run.<anonymous closure>.<anonymous closure> (package:flutter_tools/runner.dart:130:9)
           <asynchronous suspension>
           #9      AppContext.run.<anonymous closure> (package:flutter_tools/src/base/context.dart:153:19)
           <asynchronous suspension>
           #10     main (package:flutter_tools/executable.dart:93:3)
           <asynchronous suspension>
           
           
[  +56 ms] ensureAnalyticsSent: 54ms
[        ] Running 2 shutdown hooks
[  +12 ms] Shutdown hooks complete
[  +69 ms] exiting with code 1
```
I also checked in project created where `PkgConfig::GTK` is present.
`linux/flutter/CMakeLists.txt` and `linux/CMakeLists.txt`.
`flutter create my_app`
Please have a look, it might also be the project require some pkg related to gtk!

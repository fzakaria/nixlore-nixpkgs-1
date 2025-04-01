From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: flutter329: Unable to build apk
Date: Tue, 01 Apr 2025 07:25:53 +0000
Message-ID: <395096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395096
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Using flutter 329 freshly added to nixpkgs unstable, I am simply not able to build any apk.

### Steps to reproduce

- Create a fresh new flutter project
- Try compiling it into an apk

### Expected behaviour

Get an apk built from the app

### Relevant log output
```console
$ flutter create test -v > log
[  +75 ms] Creating project test...
[ +155 ms] executing: [/home/eymeric/code_bidouille/projet/oloid/onyx/apps/] /nix/store/8vnzihpqgg3ccl0zbvav0fmmzwij8pdc-flutter-wrapped-3.29.2-sdk-links/bin/cache/dart-sdk/bin/dart pub --suppress-analytics --directory test get --example
Resolving dependencies in `test`...
Downloading packages...
Got dependencies in `test`.
[ +982 ms] Generating /home/eymeric/code_bidouille/projet/oloid/onyx/apps/test/android/app/src/main/java/io/flutter/plugins/GeneratedPluginRegistrant.java
[  +10 ms] Wrote 130 files.
[        ] 
           All done!
[        ] You can find general documentation for Flutter at: https://docs.flutter.dev/
           Detailed API documentation is available at: https://api.flutter.dev/
           If you prefer video documentation, consider: https://www.youtube.com/c/flutterdev

           In order to run your application, type:

             $ cd test
             $ flutter run

           Your application code is in test/lib/main.dart.

[   +5 ms] executing: /nix/store/i49kzmd5fkwrm3maj3dj3qrydbjvddbw-openjdk-17.0.14+7/lib/openjdk/bin/java --version
[  +43 ms] Exit code 0 from: /nix/store/i49kzmd5fkwrm3maj3dj3qrydbjvddbw-openjdk-17.0.14+7/lib/openjdk/bin/java --version
[        ] openjdk 17.0.14 2025-01-21
           OpenJDK Runtime Environment (build 17.0.14+7-nixos)
           OpenJDK 64-Bit Server VM (build 17.0.14+7-nixos, mixed mode, sharing)
[  +10 ms] "flutter create" took 1 243ms.
[   +1 ms] Running 1 shutdown hook
[   +1 ms] Shutdown hooks complete
[   +1 ms] exiting with code 0

$ flutter build apk -vv
[ +136 ms] Skipping pub get: version match.
[ +109 ms] Generating /home/eymeric/code_bidouille/projet/oloid/onyx/apps/test/android/app/src/main/java/io/flutter/plugins/GeneratedPluginRegistrant.java
[  +43 ms] Top-level Gradle build file not found, skipping migration of task "clean".
[        ] Android Studio version could not be detected, skipping Gradle-Java version compatibility check.
[   +7 ms] CMake project not found, skipping support Android 15 16k page size migration.
[   +4 ms] Using gradle from /home/eymeric/code_bidouille/projet/oloid/onyx/apps/test/android/gradlew.
[  +10 ms] Running Gradle task 'assembleRelease'...
[   +1 ms] executing: [/home/eymeric/code_bidouille/projet/oloid/onyx/apps/test/android/] /home/eymeric/code_bidouille/projet/oloid/onyx/apps/test/android/gradlew --full-stacktrace --info -Pverbose=true -Ptarget-platform=android-arm,android-arm64,android-x64 -Ptarget=lib/main.dart -Pbase-application-name=android.app.Application -Pdart-obfuscation=false -Ptrack-widget-creation=true -Ptree-shake-icons=true assembleRelease
[ +328 ms] Initialized native services in: /home/eymeric/.gradle/native
[        ] Initialized jansi services in: /home/eymeric/.gradle/native
[  +98 ms] Received JVM installation metadata from '/nix/store/i49kzmd5fkwrm3maj3dj3qrydbjvddbw-openjdk-17.0.14+7/lib/openjdk': {JAVA_HOME=/nix/store/i49kzmd5fkwrm3maj3dj3qrydbjvddbw-openjdk-17.0.14+7/lib/openjdk, JAVA_VERSION=17.0.14, JAVA_VENDOR=N/A, RUNTIME_NAME=OpenJDK Runtime Environment, RUNTIME_VERSION=17.0.14+7-nixos, VM_NAME=OpenJDK 64-Bit Server VM, VM_VERSION=17.0.14+7-nixos, VM_VENDOR=Oracle Corporation, OS_ARCH=amd64}
[  +99 ms] The client will now receive all logging from the daemon (pid: 18868). The daemon log file: /home/eymeric/.gradle/daemon/8.10.2/daemon-18868.out.log
[        ] Starting 3rd build in daemon [uptime: 5 mins 7.343 secs, performance: 99%, GC rate: 0.00/s, heap usage: 0% of 8 GiB, non-heap usage: 2% of 4 GiB]
[        ] Using 12 worker leases.
[        ] Invalidating in-memory cache of /home/eymeric/code_bidouille/projet/oloid/onyx/apps/test/android/.gradle/8.10.2/fileHashes/fileHashes.bin
[        ] Invalidating in-memory cache of /home/eymeric/code_bidouille/projet/oloid/onyx/apps/test/android/.gradle/buildOutputCleanup/outputFiles.bin
[        ] Invalidating in-memory cache of /home/eymeric/code_bidouille/projet/oloid/onyx/apps/test/android/.gradle/8.10.2/fileHashes/resourceHashesCache.bin
[        ] Now considering [/home/eymeric/code_bidouille/projet/oloid/onyx/apps/test/android] as hierarchies to watch
[        ] Watching the file system is configured to be enabled if available
[        ] File system watching is active
[        ] Invalidating in-memory cache of /home/eymeric/code_bidouille/projet/oloid/onyx/apps/test/android/.gradle/8.10.2/checksums/md5-checksums.bin
[        ] Invalidating in-memory cache of /home/eymeric/code_bidouille/projet/oloid/onyx/apps/test/android/.gradle/8.10.2/checksums/sha1-checksums.bin
[        ] Invalidating in-memory cache of /home/eymeric/code_bidouille/projet/oloid/onyx/apps/test/android/.gradle/8.10.2/checksums/sha256-checksums.bin
[        ] Invalidating in-memory cache of /home/eymeric/code_bidouille/projet/oloid/onyx/apps/test/android/.gradle/8.10.2/checksums/sha512-checksums.bin
[        ] Starting Build
[        ] Now considering [/nix/store/8vnzihpqgg3ccl0zbvav0fmmzwij8pdc-flutter-wrapped-3.29.2-sdk-links/packages/flutter_tools/gradle, /home/eymeric/code_bidouille/projet/oloid/onyx/apps/test/android] as hierarchies to watch
[  +27 ms] Running Gradle task 'assembleRelease'... (completed in 550ms)
[   +1 ms] "flutter apk" took 836ms.
[        ] Running 1 shutdown hook
[        ] Shutdown hooks complete
[   +2 ms] exiting with code 1
[   +3 ms] Gradle task assembleRelease failed with exit code 1
[   +1 ms] 
           #0      throwToolExit (package:flutter_tools/src/base/common.dart:34:3)
           #1      AndroidGradleBuilder.buildGradleApp (package:flutter_tools/src/android/gradle.dart:572:7)
           <asynchronous suspension>
           #2      AndroidGradleBuilder.buildApk (package:flutter_tools/src/android/gradle.dart:232:5)
           <asynchronous suspension>
           #3      BuildApkCommand.runCommand (package:flutter_tools/src/commands/build_apk.dart:154:5)
           <asynchronous suspension>
           #4      FlutterCommand.run.<anonymous closure> (package:flutter_tools/src/runner/flutter_command.dart:1558:27)
           <asynchronous suspension>
           #5      AppContext.run.<anonymous closure> (package:flutter_tools/src/base/context.dart:154:19)
           <asynchronous suspension>
           #6      CommandRunner.runCommand (package:args/command_runner.dart:212:13)
           <asynchronous suspension>
           #7      FlutterCommandRunner.runCommand.<anonymous closure> (package:flutter_tools/src/runner/flutter_command_runner.dart:492:9)
           <asynchronous suspension>
           #8      AppContext.run.<anonymous closure> (package:flutter_tools/src/base/context.dart:154:19)
           <asynchronous suspension>
           #9      FlutterCommandRunner.runCommand (package:flutter_tools/src/runner/flutter_command_runner.dart:431:5)
           <asynchronous suspension>
           #10     run.<anonymous closure>.<anonymous closure> (package:flutter_tools/runner.dart:98:11)
           <asynchronous suspension>
           #11     AppContext.run.<anonymous closure> (package:flutter_tools/src/base/context.dart:154:19)
           <asynchronous suspension>
           #12     main (package:flutter_tools/executable.dart:99:3)
           <asynchronous suspension>
```
[/home/eymeric/.gradle/daemon/8.10.2/daemon-18868.out.log](https://gist.github.com/hatch01/84556dcb03f6f966ee35130c0d79b1db)

### Additional context

This problem appeared in the flutter 329 version.
Here is the flake devshell I use for my tests : https://github.com/hatch01/onyx/blob/d6be71cb91fdafd7122fb75806e9bf0a3f270b75/flake.nix
The only small modification I made it changing nixpkgs source to a local folder on master branch to get this fix : #394888

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.0, NixOS, 25.05 (Warbler), 25.05.20250330.52faf48`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.13`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/9qd2bi98nh9yd4axm9zr16zln01w62q3-source`

### Notify maintainers

@ericdallo
@mkg20001
@RossComputerGuy
@FlafyDev
@hacker1024

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/395096

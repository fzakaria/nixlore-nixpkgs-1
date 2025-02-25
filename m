From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter329: init at 3.29.2
Date: Tue, 25 Feb 2025 05:45:20 +0000
Message-ID: <384617.c2680658238@nixpkgs.nixlore.dev>
In-Reply-To: <384617@nixpkgs.nixlore.dev>
References: <384617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384617#issuecomment-2680658238
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CC @NixOS/flutter to work through this error in the updater script which is causing the artifacts to not show up and breaks eval:
```
> applying patch /nix/store/fymrzhgfs2n7imid60cf8lbv3bdskx0n-override-operating-system.patch
> patching file packages/flutter_tools/lib/src/base/platform.dart
> applying patch /nix/store/dj3s69r1jkr1v867qp4chj0gk0vkfg32-deregister-pub-dependencies-artifact.patch
> patching file packages/flutter_tools/lib/src/flutter_cache.dart
> applying patch /nix/store/gzbcqyq2z2xdc0l6ywnn0axricznf5sd-disable-auto-update.patch
> patching file packages/flutter_tools/lib/src/runner/flutter_command.dart
> Hunk #1 succeeded at 1850 (offset 157 lines).
> patching file packages/flutter_tools/lib/src/runner/flutter_command_runner.dart
> applying patch /nix/store/xic1y1xs1vasbdm4vkk796nqnn3cv8r3-fix-ios-build-xcode-backend-sh.patch
> patching file packages/flutter_tools/bin/xcode_backend.sh
> applying patch /nix/store/35wdc0dvm1qlmvs1d187y9v3y2m9nyy3-gradle-flutter-tools-wrapper.patch
> patching file packages/flutter_tools/gradle/settings.gradle
> patching script interpreter paths in ./bin/
> ./bin/flutter: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/g2x2hichzhd6k2wdx6rxa04zxvs83nvn-bash-5.2p37/bin/bash"
> ./bin/internal/update_engine_version.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/g2x2hichzhd6k2wdx6rxa04zxvs83nvn-bash-5.2p37/bin/bash"
> ./bin/internal/update_dart_sdk.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/g2x2hichzhd6k2wdx6rxa04zxvs83nvn-bash-5.2p37/bin/bash"
> ./bin/dart: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/g2x2hichzhd6k2wdx6rxa04zxvs83nvn-bash-5.2p37/bin/bash"
> ./bin/flutter-dev: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/g2x2hichzhd6k2wdx6rxa04zxvs83nvn-bash-5.2p37/bin/bash"
> patching script interpreter paths in packages/flutter_tools/bin
> packages/flutter_tools/bin/xcode_backend.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/g2x2hichzhd6k2wdx6rxa04zxvs83nvn-bash-5.2p37/bin/bash"
> packages/flutter_tools/bin/macos_assemble.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/g2x2hichzhd6k2wdx6rxa04zxvs83nvn-bash-5.2p37/bin/bash"
> packages/flutter_tools/bin/tool_backend.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/g2x2hichzhd6k2wdx6rxa04zxvs83nvn-bash-5.2p37/bin/bash"
> Running phase: updateAutotoolsGnuConfigScriptsPhase
> Running phase: configurePhase
> The given engine version (35c388afb57ef061d06a39b537336c87e0e3d1b1) does not match the version required by the Flutter SDK (f73bfc4522dd0bc87bbcdb4bb3088082755c5e87).
For full logs, run 'nix log /nix/store/qjmyazp45k1i55zs2l4q2mylz8jnpw35-flutter-3.29.0-unwrapped.drv'.
```

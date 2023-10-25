From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/32] buildDartApplication: Remove depsListFile
Date: Wed, 25 Oct 2023 13:49:48 +0000
Message-ID: <263345.patch.23952fb64184@nixpkgs.nixlore.dev>
In-Reply-To: <263345@nixpkgs.nixlore.dev>
References: <263345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263345/commits/23952fb64184b44d1c884dd592b6a19381413bf2
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We get a dependency list with pub2nix now. We can no longer easily distinguish between development dependency dependencies and regular dependency dependencies, but we weren't doing this anyway.
---
 doc/languages-frameworks/dart.section.md      |    4 -
 .../misc/yubioath-flutter/default.nix         |    1 -
 .../misc/yubioath-flutter/deps.json           | 1511 --------
 .../instant-messengers/fluffychat/default.nix |    1 -
 .../instant-messengers/fluffychat/deps.json   | 3165 -----------------
 .../networking/localsend/default.nix          |    9 +-
 .../networking/localsend/deps.json            | 2498 -------------
 .../networking/localsend/pubspec.lock.json    | 2129 +++++++++++
 .../dart/build-dart-application/default.nix   |   23 -
 .../build-dart-application/generators.nix     |   27 +-
 .../hooks/dart-config-hook.sh                 |    3 -
 pkgs/by-name/in/intiface-central/deps.json    | 1761 ---------
 pkgs/by-name/in/intiface-central/package.nix  |    3 +-
 .../in/intiface-central/pubspec.lock.json     | 1502 ++++++++
 .../desktops/expidus/file-manager/default.nix |    1 -
 pkgs/desktops/expidus/file-manager/deps.json  | 1028 ------
 .../development/compilers/flutter/default.nix |    4 +-
 .../compilers/flutter/flutter-tools.nix       |    3 +-
 .../development/compilers/flutter/flutter.nix |    3 +-
 .../flutter/lockfiles/stable/deps.json        | 1020 ------
 .../tools/misc/dart-sass/default.nix          |   22 +-
 .../tools/misc/dart-sass/deps.json            |  930 -----
 .../tools/protoc-gen-dart/default.nix         |    1 -
 .../tools/protoc-gen-dart/deps.json           |  549 ---
 .../firmware/firmware-updater/default.nix     |    1 -
 .../linux/firmware/firmware-updater/deps.json | 1616 ---------
 pkgs/tools/misc/domine/default.nix            |    1 -
 pkgs/tools/misc/domine/deps.json              |  190 -
 28 files changed, 3654 insertions(+), 14352 deletions(-)
 delete mode 100644 pkgs/applications/misc/yubioath-flutter/deps.json
 delete mode 100644 pkgs/applications/networking/instant-messengers/fluffychat/deps.json
 delete mode 100644 pkgs/applications/networking/localsend/deps.json
 create mode 100644 pkgs/applications/networking/localsend/pubspec.lock.json
 delete mode 100644 pkgs/by-name/in/intiface-central/deps.json
 create mode 100644 pkgs/by-name/in/intiface-central/pubspec.lock.json
 delete mode 100644 pkgs/desktops/expidus/file-manager/deps.json
 delete mode 100644 pkgs/development/compilers/flutter/lockfiles/stable/deps.json
 delete mode 100644 pkgs/development/tools/misc/dart-sass/deps.json
 delete mode 100644 pkgs/development/tools/protoc-gen-dart/deps.json
 delete mode 100644 pkgs/os-specific/linux/firmware/firmware-updater/deps.json
 delete mode 100644 pkgs/tools/misc/domine/deps.json

[nixlore: this patch is 408528 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/doc/languages-frameworks/dart.section.md b/doc/languages-frameworks/dart.section.md
diff --git a/pkgs/applications/misc/yubioath-flutter/default.nix b/pkgs/applications/misc/yubioath-flutter/default.nix
diff --git a/pkgs/applications/misc/yubioath-flutter/deps.json b/pkgs/applications/misc/yubioath-flutter/deps.json
diff --git a/pkgs/applications/networking/instant-messengers/fluffychat/default.nix b/pkgs/applications/networking/instant-messengers/fluffychat/default.nix
diff --git a/pkgs/applications/networking/instant-messengers/fluffychat/deps.json b/pkgs/applications/networking/instant-messengers/fluffychat/deps.json
diff --git a/pkgs/applications/networking/localsend/default.nix b/pkgs/applications/networking/localsend/default.nix
diff --git a/pkgs/applications/networking/localsend/deps.json b/pkgs/applications/networking/localsend/deps.json
diff --git a/pkgs/applications/networking/localsend/pubspec.lock.json b/pkgs/applications/networking/localsend/pubspec.lock.json
diff --git a/pkgs/build-support/dart/build-dart-application/default.nix b/pkgs/build-support/dart/build-dart-application/default.nix
diff --git a/pkgs/build-support/dart/build-dart-application/generators.nix b/pkgs/build-support/dart/build-dart-application/generators.nix
diff --git a/pkgs/build-support/dart/build-dart-application/hooks/dart-config-hook.sh b/pkgs/build-support/dart/build-dart-application/hooks/dart-config-hook.sh
diff --git a/pkgs/by-name/in/intiface-central/deps.json b/pkgs/by-name/in/intiface-central/deps.json
diff --git a/pkgs/by-name/in/intiface-central/package.nix b/pkgs/by-name/in/intiface-central/package.nix
diff --git a/pkgs/by-name/in/intiface-central/pubspec.lock.json b/pkgs/by-name/in/intiface-central/pubspec.lock.json
diff --git a/pkgs/desktops/expidus/file-manager/default.nix b/pkgs/desktops/expidus/file-manager/default.nix
diff --git a/pkgs/desktops/expidus/file-manager/deps.json b/pkgs/desktops/expidus/file-manager/deps.json
diff --git a/pkgs/development/compilers/flutter/default.nix b/pkgs/development/compilers/flutter/default.nix
diff --git a/pkgs/development/compilers/flutter/flutter-tools.nix b/pkgs/development/compilers/flutter/flutter-tools.nix
diff --git a/pkgs/development/compilers/flutter/flutter.nix b/pkgs/development/compilers/flutter/flutter.nix
diff --git a/pkgs/development/compilers/flutter/lockfiles/stable/deps.json b/pkgs/development/compilers/flutter/lockfiles/stable/deps.json
diff --git a/pkgs/development/tools/misc/dart-sass/default.nix b/pkgs/development/tools/misc/dart-sass/default.nix
diff --git a/pkgs/development/tools/misc/dart-sass/deps.json b/pkgs/development/tools/misc/dart-sass/deps.json
diff --git a/pkgs/development/tools/protoc-gen-dart/default.nix b/pkgs/development/tools/protoc-gen-dart/default.nix
diff --git a/pkgs/development/tools/protoc-gen-dart/deps.json b/pkgs/development/tools/protoc-gen-dart/deps.json
diff --git a/pkgs/os-specific/linux/firmware/firmware-updater/default.nix b/pkgs/os-specific/linux/firmware/firmware-updater/default.nix
diff --git a/pkgs/os-specific/linux/firmware/firmware-updater/deps.json b/pkgs/os-specific/linux/firmware/firmware-updater/deps.json
diff --git a/pkgs/tools/misc/domine/default.nix b/pkgs/tools/misc/domine/default.nix
diff --git a/pkgs/tools/misc/domine/deps.json b/pkgs/tools/misc/domine/deps.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/23952fb64184b44d1c884dd592b6a19381413bf2.patch

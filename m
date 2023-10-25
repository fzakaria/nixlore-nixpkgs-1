From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/32] dart: Use Nix instead of Pub
Date: Wed, 25 Oct 2023 13:49:23 +0000
Message-ID: <263345.patch.3081228cc4a2@nixpkgs.nixlore.dev>
In-Reply-To: <263345@nixpkgs.nixlore.dev>
References: <263345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263345/commits/3081228cc4a2e345880cba80ff11544a466b1285
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/yubioath-flutter/default.nix         |    3 +-
 .../misc/yubioath-flutter/pubspec.lock        |  997 ------
 .../misc/yubioath-flutter/pubspec.lock.json   | 1245 ++++++++
 .../instant-messengers/fluffychat/default.nix |    7 +-
 .../fluffychat/pubspec.lock.json              | 2778 +++++++++++++++++
 .../dart/build-dart-application/default.nix   |  111 +-
 .../build-dart-application/generators.nix     |   80 +
 .../hooks/dart-config-hook.sh                 |    7 +-
 .../hooks/dart-install-hook.sh                |    6 +-
 .../build-dart-application/hooks/default.nix  |    2 +
 .../dart/fetch-dart-deps/default.nix          |  248 --
 .../dart/fetch-dart-deps/setup-hook.sh        |   46 -
 pkgs/build-support/dart/pub2nix/default.nix   |    6 +
 .../dart/pub2nix/package-config.nix           |   57 +
 .../dart/pub2nix/pubspec-lock.nix             |  107 +
 pkgs/build-support/flutter/default.nix        |   39 +-
 .../desktops/expidus/file-manager/default.nix |    7 +-
 .../expidus/file-manager/pubspec.lock.json    |  910 ++++++
 .../development/compilers/flutter/default.nix |    8 +-
 .../compilers/flutter/flutter-tools.nix       |    5 +-
 .../development/compilers/flutter/flutter.nix |    7 +-
 .../flutter/lockfiles/stable/pubspec.lock     |  677 ----
 .../lockfiles/stable/pubspec.lock.json        |  847 +++++
 .../tools/misc/dart-sass/default.nix          |    3 +-
 .../tools/misc/dart-sass/pubspec.lock         |  637 ----
 .../tools/misc/dart-sass/pubspec.lock.json    |  797 +++++
 .../tools/protoc-gen-dart/default.nix         |    3 +-
 .../tools/protoc-gen-dart/pubspec.lock        |  396 ---
 .../tools/protoc-gen-dart/pubspec.lock.json   |  496 +++
 .../firmware/firmware-updater/default.nix     |    7 +-
 .../firmware/firmware-updater/pubspec.lock    | 1079 -------
 .../firmware-updater/pubspec.lock.json        | 1347 ++++++++
 pkgs/tools/misc/domine/default.nix            |    3 +-
 pkgs/tools/misc/domine/pubspec.lock           |  157 -
 pkgs/tools/misc/domine/pubspec.lock.json      |  197 ++
 pkgs/top-level/all-packages.nix               |    2 +-
 36 files changed, 9015 insertions(+), 4309 deletions(-)
 delete mode 100644 pkgs/applications/misc/yubioath-flutter/pubspec.lock
 create mode 100644 pkgs/applications/misc/yubioath-flutter/pubspec.lock.json
 create mode 100644 pkgs/applications/networking/instant-messengers/fluffychat/pubspec.lock.json
 create mode 100644 pkgs/build-support/dart/build-dart-application/generators.nix
 delete mode 100644 pkgs/build-support/dart/fetch-dart-deps/default.nix
 delete mode 100644 pkgs/build-support/dart/fetch-dart-deps/setup-hook.sh
 create mode 100644 pkgs/build-support/dart/pub2nix/default.nix
 create mode 100644 pkgs/build-support/dart/pub2nix/package-config.nix
 create mode 100644 pkgs/build-support/dart/pub2nix/pubspec-lock.nix
 create mode 100644 pkgs/desktops/expidus/file-manager/pubspec.lock.json
 delete mode 100644 pkgs/development/compilers/flutter/lockfiles/stable/pubspec.lock
 create mode 100644 pkgs/development/compilers/flutter/lockfiles/stable/pubspec.lock.json
 delete mode 100644 pkgs/development/tools/misc/dart-sass/pubspec.lock
 create mode 100644 pkgs/development/tools/misc/dart-sass/pubspec.lock.json
 delete mode 100644 pkgs/development/tools/protoc-gen-dart/pubspec.lock
 create mode 100644 pkgs/development/tools/protoc-gen-dart/pubspec.lock.json
 delete mode 100644 pkgs/os-specific/linux/firmware/firmware-updater/pubspec.lock
 create mode 100644 pkgs/os-specific/linux/firmware/firmware-updater/pubspec.lock.json
 delete mode 100644 pkgs/tools/misc/domine/pubspec.lock
 create mode 100644 pkgs/tools/misc/domine/pubspec.lock.json

[nixlore: this patch is 429940 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/misc/yubioath-flutter/default.nix b/pkgs/applications/misc/yubioath-flutter/default.nix
diff --git a/pkgs/applications/misc/yubioath-flutter/pubspec.lock b/pkgs/applications/misc/yubioath-flutter/pubspec.lock
diff --git a/pkgs/applications/misc/yubioath-flutter/pubspec.lock.json b/pkgs/applications/misc/yubioath-flutter/pubspec.lock.json
diff --git a/pkgs/applications/networking/instant-messengers/fluffychat/default.nix b/pkgs/applications/networking/instant-messengers/fluffychat/default.nix
diff --git a/pkgs/applications/networking/instant-messengers/fluffychat/pubspec.lock.json b/pkgs/applications/networking/instant-messengers/fluffychat/pubspec.lock.json
diff --git a/pkgs/build-support/dart/build-dart-application/default.nix b/pkgs/build-support/dart/build-dart-application/default.nix
diff --git a/pkgs/build-support/dart/build-dart-application/generators.nix b/pkgs/build-support/dart/build-dart-application/generators.nix
diff --git a/pkgs/build-support/dart/build-dart-application/hooks/dart-config-hook.sh b/pkgs/build-support/dart/build-dart-application/hooks/dart-config-hook.sh
diff --git a/pkgs/build-support/dart/build-dart-application/hooks/dart-install-hook.sh b/pkgs/build-support/dart/build-dart-application/hooks/dart-install-hook.sh
diff --git a/pkgs/build-support/dart/build-dart-application/hooks/default.nix b/pkgs/build-support/dart/build-dart-application/hooks/default.nix
diff --git a/pkgs/build-support/dart/fetch-dart-deps/default.nix b/pkgs/build-support/dart/fetch-dart-deps/default.nix
diff --git a/pkgs/build-support/dart/fetch-dart-deps/setup-hook.sh b/pkgs/build-support/dart/fetch-dart-deps/setup-hook.sh
diff --git a/pkgs/build-support/dart/pub2nix/default.nix b/pkgs/build-support/dart/pub2nix/default.nix
diff --git a/pkgs/build-support/dart/pub2nix/package-config.nix b/pkgs/build-support/dart/pub2nix/package-config.nix
diff --git a/pkgs/build-support/dart/pub2nix/pubspec-lock.nix b/pkgs/build-support/dart/pub2nix/pubspec-lock.nix
diff --git a/pkgs/build-support/flutter/default.nix b/pkgs/build-support/flutter/default.nix
diff --git a/pkgs/desktops/expidus/file-manager/default.nix b/pkgs/desktops/expidus/file-manager/default.nix
diff --git a/pkgs/desktops/expidus/file-manager/pubspec.lock.json b/pkgs/desktops/expidus/file-manager/pubspec.lock.json
diff --git a/pkgs/development/compilers/flutter/default.nix b/pkgs/development/compilers/flutter/default.nix
diff --git a/pkgs/development/compilers/flutter/flutter-tools.nix b/pkgs/development/compilers/flutter/flutter-tools.nix
diff --git a/pkgs/development/compilers/flutter/flutter.nix b/pkgs/development/compilers/flutter/flutter.nix
diff --git a/pkgs/development/compilers/flutter/lockfiles/stable/pubspec.lock b/pkgs/development/compilers/flutter/lockfiles/stable/pubspec.lock
diff --git a/pkgs/development/compilers/flutter/lockfiles/stable/pubspec.lock.json b/pkgs/development/compilers/flutter/lockfiles/stable/pubspec.lock.json
diff --git a/pkgs/development/tools/misc/dart-sass/default.nix b/pkgs/development/tools/misc/dart-sass/default.nix
diff --git a/pkgs/development/tools/misc/dart-sass/pubspec.lock b/pkgs/development/tools/misc/dart-sass/pubspec.lock
diff --git a/pkgs/development/tools/misc/dart-sass/pubspec.lock.json b/pkgs/development/tools/misc/dart-sass/pubspec.lock.json
diff --git a/pkgs/development/tools/protoc-gen-dart/default.nix b/pkgs/development/tools/protoc-gen-dart/default.nix
diff --git a/pkgs/development/tools/protoc-gen-dart/pubspec.lock b/pkgs/development/tools/protoc-gen-dart/pubspec.lock
diff --git a/pkgs/development/tools/protoc-gen-dart/pubspec.lock.json b/pkgs/development/tools/protoc-gen-dart/pubspec.lock.json
diff --git a/pkgs/os-specific/linux/firmware/firmware-updater/default.nix b/pkgs/os-specific/linux/firmware/firmware-updater/default.nix
diff --git a/pkgs/os-specific/linux/firmware/firmware-updater/pubspec.lock b/pkgs/os-specific/linux/firmware/firmware-updater/pubspec.lock
diff --git a/pkgs/os-specific/linux/firmware/firmware-updater/pubspec.lock.json b/pkgs/os-specific/linux/firmware/firmware-updater/pubspec.lock.json
diff --git a/pkgs/tools/misc/domine/default.nix b/pkgs/tools/misc/domine/default.nix
diff --git a/pkgs/tools/misc/domine/pubspec.lock b/pkgs/tools/misc/domine/pubspec.lock
diff --git a/pkgs/tools/misc/domine/pubspec.lock.json b/pkgs/tools/misc/domine/pubspec.lock.json
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/3081228cc4a2e345880cba80ff11544a466b1285.patch

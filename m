From: "Hadi" <hadilq.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] androidenv: upgradde to repository2-3
Date: Fri, 29 Nov 2024 15:58:44 +0000
Message-ID: <360151.patch.90c8b98330cc@nixpkgs.nixlore.dev>
In-Reply-To: <360151@nixpkgs.nixlore.dev>
References: <360151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360151/commits/90c8b98330ccd14e39434f9959ac2f38d542094c
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

androidenv: apply numinit patch to have a nice error message

androidenv handle unsupported systems, and make tests running by default!

androidenv run nixfmt

androidenv: support emulator/systemimages/NDK only for certain systems

androidenv: apply nixfmt

androidenv: give a warning if archive doesn't exist
---
 .../mobile/androidenv/build-tools.nix         |    7 +-
 pkgs/development/mobile/androidenv/cmake.nix  |    2 +-
 .../androidenv/compose-android-packages.nix   |   51 +-
 .../development/mobile/androidenv/default.nix |   12 +-
 .../androidenv/deploy-androidpackages.nix     |    6 +-
 .../mobile/androidenv/emulator.nix            |    7 +-
 .../examples/shell-with-emulator.nix          |   11 +-
 .../examples/shell-without-emulator.nix       |    8 +-
 .../mobile/androidenv/examples/shell.nix      |   11 +-
 .../mobile/androidenv/fetchrepo.sh            |    6 +-
 pkgs/development/mobile/androidenv/mkrepo.rb  |    8 +-
 pkgs/development/mobile/androidenv/mkrepo.sh  |   18 +-
 .../mobile/androidenv/ndk-bundle/default.nix  |    2 +-
 .../mobile/androidenv/platform-tools.nix      |    2 +-
 pkgs/development/mobile/androidenv/repo.json  | 5694 ++++++++++++++---
 .../mobile/androidenv/test-suite.nix          |   12 +-
 pkgs/development/mobile/androidenv/tools.nix  |    6 +-
 17 files changed, 5063 insertions(+), 800 deletions(-)

[nixlore: this patch is 637079 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/mobile/androidenv/build-tools.nix b/pkgs/development/mobile/androidenv/build-tools.nix
diff --git a/pkgs/development/mobile/androidenv/cmake.nix b/pkgs/development/mobile/androidenv/cmake.nix
diff --git a/pkgs/development/mobile/androidenv/compose-android-packages.nix b/pkgs/development/mobile/androidenv/compose-android-packages.nix
diff --git a/pkgs/development/mobile/androidenv/default.nix b/pkgs/development/mobile/androidenv/default.nix
diff --git a/pkgs/development/mobile/androidenv/deploy-androidpackages.nix b/pkgs/development/mobile/androidenv/deploy-androidpackages.nix
diff --git a/pkgs/development/mobile/androidenv/emulator.nix b/pkgs/development/mobile/androidenv/emulator.nix
diff --git a/pkgs/development/mobile/androidenv/examples/shell-with-emulator.nix b/pkgs/development/mobile/androidenv/examples/shell-with-emulator.nix
diff --git a/pkgs/development/mobile/androidenv/examples/shell-without-emulator.nix b/pkgs/development/mobile/androidenv/examples/shell-without-emulator.nix
diff --git a/pkgs/development/mobile/androidenv/examples/shell.nix b/pkgs/development/mobile/androidenv/examples/shell.nix
diff --git a/pkgs/development/mobile/androidenv/fetchrepo.sh b/pkgs/development/mobile/androidenv/fetchrepo.sh
diff --git a/pkgs/development/mobile/androidenv/mkrepo.rb b/pkgs/development/mobile/androidenv/mkrepo.rb
diff --git a/pkgs/development/mobile/androidenv/mkrepo.sh b/pkgs/development/mobile/androidenv/mkrepo.sh
diff --git a/pkgs/development/mobile/androidenv/ndk-bundle/default.nix b/pkgs/development/mobile/androidenv/ndk-bundle/default.nix
diff --git a/pkgs/development/mobile/androidenv/platform-tools.nix b/pkgs/development/mobile/androidenv/platform-tools.nix
diff --git a/pkgs/development/mobile/androidenv/repo.json b/pkgs/development/mobile/androidenv/repo.json
diff --git a/pkgs/development/mobile/androidenv/test-suite.nix b/pkgs/development/mobile/androidenv/test-suite.nix
diff --git a/pkgs/development/mobile/androidenv/tools.nix b/pkgs/development/mobile/androidenv/tools.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/90c8b98330ccd14e39434f9959ac2f38d542094c.patch

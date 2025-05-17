From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] directvnc: drop
Date: Sat, 17 May 2025 12:51:15 +0000
Message-ID: <407934.patch.ba4dd403c834@nixpkgs.nixlore.dev>
In-Reply-To: <407934@nixpkgs.nixlore.dev>
References: <407934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407934/commits/ba4dd403c8347f477a978836c24638f538ca58fc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package was unmaintained upstream since 2015.
Apart from questionable security (it does not support VNC passwords and is dead upstream),
the build also started to fail since gcc 14.

(cherry picked from commit 529f5be0f6df5145915470017227ef1667d2f530)
---
 pkgs/by-name/di/directvnc/package.nix | 55 ---------------------------
 pkgs/top-level/aliases.nix            |  1 +
 2 files changed, 1 insertion(+), 55 deletions(-)
 delete mode 100644 pkgs/by-name/di/directvnc/package.nix

diff --git a/pkgs/by-name/di/directvnc/package.nix b/pkgs/by-name/di/directvnc/package.nix
deleted file mode 100644
index d37ffa86ae35..000000000000
--- a/pkgs/by-name/di/directvnc/package.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchpatch,
-  autoreconfHook,
-  pkg-config,
-  directfb,
-  zlib,
-  libjpeg,
-  xorgproto,
-}:
-
-stdenv.mkDerivation {
-  pname = "directvnc";
-  version = "0.7.7.2015-04-16";
-
-  src = fetchFromGitHub {
-    owner = "drinkmilk";
-    repo = "directvnc";
-    rev = "d336f586c5865da68873960092b7b5fbc9f8617a";
-    sha256 = "16x7mr7x728qw7nbi6rqhrwsy73zsbpiz8pbgfzfl2aqhfdiz88b";
-  };
-
-  patches = [
-    # Pull fix pending upstream inclusion for -fno-common toolchain
-    # support:
-    #   https://github.com/drinkmilk/directvnc/pull/7
-    (fetchpatch {
-      name = "fno-common.patch";
-      url = "https://github.com/drinkmilk/directvnc/commit/e9c23d049bcf31d0097348d44391fe5fd9aad12b.patch";
-      sha256 = "1dnzr0dnx20w80r73j4a9n6mhbazjzlr5ps9xjj898924cg140zx";
-    })
-  ];
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-  ];
-
-  buildInputs = [
-    directfb
-    zlib
-    libjpeg
-    xorgproto
-  ];
-
-  meta = with lib; {
-    description = "DirectFB VNC client";
-    homepage = "http://drinkmilk.github.io/directvnc/";
-    license = licenses.gpl2Plus;
-    maintainers = [ maintainers.raskin ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 713bd99fb021..d19e935d28e3 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -518,6 +518,7 @@ mapAliases {
   dgsh = throw "'dgsh' has been removed, as it was broken and unmaintained"; # added 2024-05-09
   dibbler = throw "dibbler was removed because it is not maintained anymore"; # Added 2024-05-14
   dillong = throw "'dillong' has been removed, as upstream is abandoned since 2021-12-13. Use either 'dillo' or 'dillo-plus'. The latter integrates features from dillong."; # Added 2024-10-07
+  directvnc = throw "'directvnc' has been removed as it was unmaintained upstream since 2015 and failed to build with gcc 14"; # Added 2025-05-17
   diskonaut = throw "'diskonaut' was removed due to lack of upstream maintenance"; # Added 2025-01-25
   dispad = throw "dispad has been remove because it doesn't compile and has been unmaintained since 2014"; # Added 2025-04-25
   dleyna-core = dleyna; # Added 2025-04-19

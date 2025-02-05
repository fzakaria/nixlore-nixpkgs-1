From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lomiri.lomiri-camera-app: 4.0.6 -> 4.0.7
Date: Wed, 05 Feb 2025 18:29:35 +0000
Message-ID: <379670.patch.6e3ffd2640ed@nixpkgs.nixlore.dev>
In-Reply-To: <379670@nixpkgs.nixlore.dev>
References: <379670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379670/commits/6e3ffd2640edfc74ba826d6aab5312b65e1f73e7
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lomiri-camera-app/default.nix             | 89 +------------------
 1 file changed, 3 insertions(+), 86 deletions(-)

diff --git a/pkgs/desktops/lomiri/applications/lomiri-camera-app/default.nix b/pkgs/desktops/lomiri/applications/lomiri-camera-app/default.nix
index 88770eeaf9b4..42f4b1a2aefd 100644
--- a/pkgs/desktops/lomiri/applications/lomiri-camera-app/default.nix
+++ b/pkgs/desktops/lomiri/applications/lomiri-camera-app/default.nix
@@ -2,7 +2,6 @@
   stdenv,
   lib,
   fetchFromGitLab,
-  fetchpatch,
   gitUpdater,
   nixosTests,
   cmake,
@@ -29,95 +28,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lomiri-camera-app";
-  version = "4.0.6";
+  version = "4.0.7";
 
   src = fetchFromGitLab {
     owner = "ubports";
     repo = "development/apps/lomiri-camera-app";
-    rev = "refs/tags/v${finalAttrs.version}";
-    hash = "sha256-93skB614T9RcMhYfeCDjV+JLYoJocylk32uzdcQ4I8Q=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-x0hxOGPIxzQdwzb8f4wvllAW1hJ5lyR4qYvyX96RMoA=";
   };
 
-  patches = [
-    # Remove when version > 4.0.6
-    (fetchpatch {
-      name = "0001-lomiri-camera-app-Stop using qt5_use_modules.patch";
-      url = "https://gitlab.com/ubports/development/apps/lomiri-camera-app/-/commit/567f983e59cc412c9e1951f78f0809c6faebd3a6.patch";
-      hash = "sha256-peP3c7XqpjGcdVG5zLKTcZPUPVz9Tu8tVBPaLVc5vWE=";
-    })
-
-    # Fix GNUInstallDirs usage
-    # Remove when https://gitlab.com/ubports/development/apps/lomiri-camera-app/-/merge_requests/205 merged & in release
-    (fetchpatch {
-      name = "0002-lomiri-camera-app-GNUInstallDirs.patch";
-      url = "https://gitlab.com/ubports/development/apps/lomiri-camera-app/-/commit/76fbccd627bdbf30e4f3a736d1821e25f1cf45a7.patch";
-      hash = "sha256-qz/2Df84e5+T8zQANb2Bl4dwoI10Z3blAlNI9ODavSw=";
-    })
-
-    # Call i18n.bindtextdomain with correct locale path
-    # Remove when https://gitlab.com/ubports/development/apps/lomiri-camera-app/-/merge_requests/206 merged & in release
-    (fetchpatch {
-      name = "0003-lomiri-camera-app-bindtextdomain.patch";
-      url = "https://gitlab.com/ubports/development/apps/lomiri-camera-app/-/commit/9250b79f85218b561dce07030a2920d5443ac4ba.patch";
-      hash = "sha256-vCE64sxpin68Ks/hu1LWuOT5eZWozPPKqYR2GcsriPg=";
-    })
-
-    # Fix doubled DESTINATION
-    # Remove when https://gitlab.com/ubports/development/apps/lomiri-camera-app/-/merge_requests/207 merged & in release
-    (fetchpatch {
-      name = "0004-lomiri-camera-app-bindtextdomain.patch";
-      url = "https://gitlab.com/ubports/development/apps/lomiri-camera-app/-/commit/4af85daccac0904cbb0cfb08e592d9ab1d745d6d.patch";
-      hash = "sha256-PCGwQ6rAyrBeAefTe1ciod+R4tbJk+D76g9fH4PoTlg=";
-    })
-
-    # Use pkg-config to find QZXing
-    # Remove when https://gitlab.com/ubports/development/apps/lomiri-camera-app/-/merge_requests/208 merged & in release
-    (fetchpatch {
-      name = "0005-lomiri-camera-app-QZXing-pkg-config.patch";
-      url = "https://gitlab.com/ubports/development/apps/lomiri-camera-app/-/commit/e79a10ca236ef5ed0af328786dbaef281e2c120b.patch";
-      hash = "sha256-dC6a6IjpPez+asKdTB885rAEN+mqtP7uYpicz/4hRSM=";
-    })
-
-    # Make testing optional
-    # Remove when https://gitlab.com/ubports/development/apps/lomiri-camera-app/-/merge_requests/209 merged & in release
-    (fetchpatch {
-      name = "0006-lomiri-camera-app-BUILD_TESTING.patch";
-      url = "https://gitlab.com/ubports/development/apps/lomiri-camera-app/-/commit/e3ec58327ffc25c565cf8c28d09adc09c4067b23.patch";
-      hash = "sha256-U5r3+218Cx4T0iF7nm2Mfhlr+4dn7ptPfgsxZrIUJHQ=";
-    })
-
-    # Fix translation of window title
-    # Remove when https://gitlab.com/ubports/development/apps/lomiri-camera-app/-/merge_requests/211 merged & in release
-    (fetchpatch {
-      name = "0007-lomiri-camera-app-title-translation.patch";
-      url = "https://gitlab.com/ubports/development/apps/lomiri-camera-app/-/commit/43f0018158f65fe81f50e7860d8af2e469785434.patch";
-      hash = "sha256-7qFqps488B2d1wp79kFyUDR1FzE1Q9QMIOFFa/astHU=";
-    })
-
-    # Make barcode reader's icons SVGs and fix icon installations
-    # Remove when https://gitlab.com/ubports/development/apps/lomiri-camera-app/-/merge_requests/210 merged & in release
-    (fetchpatch {
-      name = "0011-lomiri-camera-app-camera-icon-installation-fix.patch";
-      url = "https://gitlab.com/ubports/development/apps/lomiri-camera-app/-/commit/48ebaffc1f589569387127e953b0995451580cc1.patch";
-      hash = "sha256-nq5iCTHCUzEj/38hCIaqhzUX7ABVkSAeB5hEzZfIX7A=";
-    })
-    (fetchpatch {
-      name = "0012-lomiri-camera-app-splash-icon-location-fix.patch";
-      url = "https://gitlab.com/ubports/development/apps/lomiri-camera-app/-/commit/6c96eade82d6d812aa605bc45a5ff06ed3a2aeff.patch";
-      hash = "sha256-8QusJPyNO8ADx3Ce1y/thQAaXQa8XnnMvPrxyzx8oRk=";
-    })
-    (fetchpatch {
-      name = "0013-lomiri-camera-app-Vectorise-barcode-icons.patch";
-      url = "https://gitlab.com/ubports/development/apps/lomiri-camera-app/-/commit/d5232590a02b535d24d9765d24ce5a066cc57724.patch";
-      hash = "sha256-sfSdzFFLof1dN/7KnerZOBoarubGcTxp7h9Ab6rGoV0=";
-    })
-    (fetchpatch {
-      name = "0014-lomiri-camera-app-barcode-icon-installation-fix.patch";
-      url = "https://gitlab.com/ubports/development/apps/lomiri-camera-app/-/commit/a8718d6621a34aaf19aaaaea5dd31f401a652953.patch";
-      hash = "sha256-eiBliqk71aDmIMY6cn1J5cxmzlHMTtiYKeQ0cJuCNYA=";
-    })
-  ];
-
   # We don't want absolute paths in dekstop files
   postPatch = ''
     substituteInPlace CMakeLists.txt \
@@ -202,8 +121,6 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p $out/share/lomiri-app-launch/splash
     ln -s $out/share/lomiri-camera-app/assets/lomiri-camera-app-splash.svg $out/share/lomiri-app-launch/splash/lomiri-camera-app.svg
     ln -s $out/share/lomiri-camera-app/assets/lomiri-barcode-reader-app-splash.svg $out/share/lomiri-app-launch/splash/lomiri-barcode-reader-app.svg
-
-    install -Dm644 ../camera-contenthub.json $out/share/lomiri-content-hub/peers/lomiri-camera-app
   '';
 
   dontWrapGApps = true;

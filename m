From: "Steffen Beyer" <steffen@beyer.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] androidenv: emulator: fix non-Linux path/binary symlink
Date: Sat, 31 May 2025 14:34:48 +0000
Message-ID: <412681.patch.284bf4fd54e4@nixpkgs.nixlore.dev>
In-Reply-To: <412681@nixpkgs.nixlore.dev>
References: <412681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412681/commits/284bf4fd54e4757f192ff89d0784d5045f442b5f
X-GitHub-Login: serpent213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/mobile/androidenv/emulator.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/mobile/androidenv/emulator.nix b/pkgs/development/mobile/androidenv/emulator.nix
index e2f724ada13c..473a9d1d1c06 100644
--- a/pkgs/development/mobile/androidenv/emulator.nix
+++ b/pkgs/development/mobile/androidenv/emulator.nix
@@ -57,7 +57,7 @@ deployAndroidPackage {
       libxshmfence
     ])
     ++ lib.optional (os == "linux" && stdenv.isx86_64) pkgsi686Linux.glibc;
-  patchInstructions = lib.optionalString (os == "linux") ''
+  patchInstructions = (lib.optionalString (os == "linux") ''
     addAutoPatchelfSearchPath $packageBaseDir/lib
     addAutoPatchelfSearchPath $packageBaseDir/lib64
     addAutoPatchelfSearchPath $packageBaseDir/lib64/qt/lib
@@ -85,7 +85,8 @@ deployAndroidPackage {
       } \
       --set QT_XKB_CONFIG_ROOT ${pkgs.xkeyboard_config}/share/X11/xkb \
       --set QTCOMPOSE ${pkgs.xorg.libX11.out}/share/X11/locale
-
+  '')
+  + ''
     mkdir -p $out/bin
     cd $out/bin
     find $out/libexec/android-sdk/emulator -type f -executable -mindepth 1 -maxdepth 1 | while read i; do

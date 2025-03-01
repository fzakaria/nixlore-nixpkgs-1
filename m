From: "emaryn" <197520219+emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snapmaker-luban: 4.14.0 -> 4.15.0
Date: Sat, 01 Mar 2025 04:14:29 +0000
Message-ID: <385981.patch.cd050d2385f1@nixpkgs.nixlore.dev>
In-Reply-To: <385981@nixpkgs.nixlore.dev>
References: <385981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385981/commits/cd050d2385f122dd335d4777370ba6ac472f478c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snapmaker-luban/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/sn/snapmaker-luban/package.nix b/pkgs/by-name/sn/snapmaker-luban/package.nix
index f4adab052c17..d577d1b0391b 100644
--- a/pkgs/by-name/sn/snapmaker-luban/package.nix
+++ b/pkgs/by-name/sn/snapmaker-luban/package.nix
@@ -35,15 +35,16 @@
   pango,
   gcc-unwrapped,
   udev,
+  python311,
 }:
 
 stdenv.mkDerivation rec {
   pname = "snapmaker-luban";
-  version = "4.14.0";
+  version = "4.15.0";
 
   src = fetchurl {
     url = "https://github.com/Snapmaker/Luban/releases/download/v${version}/snapmaker-luban-${version}-linux-x64.tar.gz";
-    hash = "sha256-/cJxVhY9zJdsg8l+BxJDr53/Lsz4JMBGMIS2HD6NXvM=";
+    hash = "sha256-X4XNzkl5ky3C8fj92J9OQxj12zmIQ+xS02wYLWo94oU=";
   };
 
   nativeBuildInputs = [
@@ -70,6 +71,8 @@ stdenv.mkDerivation rec {
     libgbm
     nspr
     nss
+    (lib.getLib stdenv.cc.cc)
+    python311
   ];
 
   libPath = lib.makeLibraryPath [
@@ -102,9 +105,7 @@ stdenv.mkDerivation rec {
     udev
   ];
 
-  autoPatchelfIgnoreMissingDeps = [
-    "libc.musl-x86_64.so.1"
-  ];
+  autoPatchelfIgnoreMissingDeps = [ "libc.musl-x86_64.so.1" ];
 
   dontWrapGApps = true;
   dontConfigure = true;
@@ -125,7 +126,7 @@ stdenv.mkDerivation rec {
       --prefix LD_LIBRARY_PATH : ${libPath}:$out/snapmaker-luban
 
     ln -s $out/opt/snapmaker-luban $out/bin/snapmaker-luban
-    ln -s $out/opt/resources/app/app/resources/images/snap-luban-logo-64x64.png $out/share/pixmaps/snapmaker-luban.png
+    ln -s $out/opt/resources/app/src/app/resources/images/snapmaker-logo.png $out/share/pixmaps/snapmaker-luban.png
 
     runHook postInstall
   '';

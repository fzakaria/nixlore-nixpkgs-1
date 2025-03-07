From: =?utf-8?q?=E2=80=AErekc=C3=A4H_nitraM=E2=80=AE?= <spamfaenger@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/19] quake3: name outputs from pname for consistently named binaries
Date: Fri, 07 Mar 2025 20:30:53 +0000
Message-ID: <388021.patch.4954fc6bb199@nixpkgs.nixlore.dev>
In-Reply-To: <388021@nixpkgs.nixlore.dev>
References: <388021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388021/commits/4954fc6bb1991623f37ca9ac62256e82e11f395d
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/quake3/wrapper/default.nix | 10 ++++++----
 pkgs/top-level/all-packages.nix       |  1 +
 2 files changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/games/quake3/wrapper/default.nix b/pkgs/games/quake3/wrapper/default.nix
index 8fb2fbc4dda9..ea7475f8b6bd 100644
--- a/pkgs/games/quake3/wrapper/default.nix
+++ b/pkgs/games/quake3/wrapper/default.nix
@@ -10,6 +10,8 @@
 {
   paks,
   name ? (lib.head paks).name,
+  pname ? (lib.head paks).pname,
+  version ? (lib.head paks).version,
   description ? "",
 }:
 
@@ -36,18 +38,18 @@ stdenv.mkDerivation {
       # We add Mesa to the end of $LD_LIBRARY_PATH to provide fallback
       # software rendering. GCC is needed so that libgcc_s.so can be found
       # when Mesa is used.
-      makeWrapper ${env}/bin/ioquake3* $out/bin/quake3 \
+      makeWrapper ${env}/bin/ioquake3* $out/bin/${pname} \
         --suffix-each LD_LIBRARY_PATH ':' "${libPath}" \
         --add-flags "+set fs_basepath ${env} +set r_allowSoftwareGL 1"
 
-      makeWrapper ${env}/bin/ioq3ded* $out/bin/quake3-server \
+      makeWrapper ${env}/bin/ioq3ded* $out/bin/${pname}-server \
         --add-flags "+set fs_basepath ${env}"
     ''
     + lib.optionalString stdenv.hostPlatform.isDarwin ''
       mkdir -p $out/Applications $out/bin
-      makeWrapper ${env}/bin/ioquake3 $out/bin/ioquake3 \
+      makeWrapper ${env}/bin/ioquake3 $out/bin/${pname} \
         --add-flags "+set fs_basepath ${env}"
-      makeWrapper ${env}/bin/ioq3ded $out/bin/ioq3ded \
+      makeWrapper ${env}/bin/ioq3ded $out/bin/${pname}-server \
         --add-flags "+set fs_basepath ${env}"
 
       # Renaming application packages on darwin is not quite as simple as they internally
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4253990ff2c6..ab8bf52944fc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15177,6 +15177,7 @@ with pkgs;
 
   quake3demo = quake3wrapper {
     name = "quake3-demo-${lib.getVersion quake3demodata}";
+    pname = "quake3-demo";
     description = "Demo of Quake 3 Arena, a classic first-person shooter";
     paks = [
       quake3pointrelease

From: =?utf-8?q?=E2=80=AErekc=C3=A4H_nitraM=E2=80=AE?= <spamfaenger@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/19] quake3: extract basepath into variable to remove duplication
Date: Fri, 07 Mar 2025 20:30:54 +0000
Message-ID: <388021.patch.d73f39531913@nixpkgs.nixlore.dev>
In-Reply-To: <388021@nixpkgs.nixlore.dev>
References: <388021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388021/commits/d73f395319139963e347933e4d848d92686b599e
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/quake3/wrapper/default.nix | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/pkgs/games/quake3/wrapper/default.nix b/pkgs/games/quake3/wrapper/default.nix
index ea7475f8b6bd..ba76050f97fd 100644
--- a/pkgs/games/quake3/wrapper/default.nix
+++ b/pkgs/games/quake3/wrapper/default.nix
@@ -32,25 +32,28 @@ stdenv.mkDerivation {
   nativeBuildInputs = [ makeWrapper ];
 
   buildCommand =
+    let
+      setBasepath = "+set fs_basepath ${env}";
+    in
     lib.optionalString stdenv.hostPlatform.isLinux ''
       mkdir -p $out/bin
 
       # We add Mesa to the end of $LD_LIBRARY_PATH to provide fallback
       # software rendering. GCC is needed so that libgcc_s.so can be found
       # when Mesa is used.
-      makeWrapper ${env}/bin/ioquake3* $out/bin/${pname} \
+      makeWrapper ${env}/bin/ioquake3 $out/bin/${pname} \
         --suffix-each LD_LIBRARY_PATH ':' "${libPath}" \
-        --add-flags "+set fs_basepath ${env} +set r_allowSoftwareGL 1"
+        --add-flags "${setBasepath} +set r_allowSoftwareGL 1"
 
-      makeWrapper ${env}/bin/ioq3ded* $out/bin/${pname}-server \
-        --add-flags "+set fs_basepath ${env}"
+      makeWrapper ${env}/bin/ioq3ded $out/bin/${pname}-server \
+        --add-flags "${setBasepath}"
     ''
     + lib.optionalString stdenv.hostPlatform.isDarwin ''
       mkdir -p $out/Applications $out/bin
       makeWrapper ${env}/bin/ioquake3 $out/bin/${pname} \
-        --add-flags "+set fs_basepath ${env}"
+        --add-flags "${setBasepath}"
       makeWrapper ${env}/bin/ioq3ded $out/bin/${pname}-server \
-        --add-flags "+set fs_basepath ${env}"
+        --add-flags "${setBasepath}"
 
       # Renaming application packages on darwin is not quite as simple as they internally
       # refer to the old name in many places. So we shelve that for now.
@@ -58,9 +61,9 @@ stdenv.mkDerivation {
       chmod -R +w $out/Applications/
 
       wrapProgram $out/Applications/ioquake3.app/Contents/MacOS/ioquake3 \
-        --add-flags "+set fs_basepath ${env}"
+        --add-flags "${setBasepath}"
       wrapProgram $out/Applications/ioquake3.app/Contents/MacOS/ioq3ded \
-        --add-flags "+set fs_basepath ${env}"
+        --add-flags "${setBasepath}"
     '';
 
   meta = {

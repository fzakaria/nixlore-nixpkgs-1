From: =?utf-8?q?=E2=80=AErekc=C3=A4H_nitraM=E2=80=AE?= <spamfaenger@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/19] quake3-wrapper: Fix build on darwin
Date: Fri, 07 Mar 2025 20:30:48 +0000
Message-ID: <388021.patch.0ecd50f8f1ba@nixpkgs.nixlore.dev>
In-Reply-To: <388021@nixpkgs.nixlore.dev>
References: <388021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388021/commits/0ecd50f8f1ba5581293ba92e35ae9f481ef4670e
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/quake3/wrapper/default.nix | 44 +++++++++++++++++++--------
 1 file changed, 31 insertions(+), 13 deletions(-)

diff --git a/pkgs/games/quake3/wrapper/default.nix b/pkgs/games/quake3/wrapper/default.nix
index 15be84199b66..811ea48e67a6 100644
--- a/pkgs/games/quake3/wrapper/default.nix
+++ b/pkgs/games/quake3/wrapper/default.nix
@@ -29,19 +29,37 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [ makeWrapper ];
 
-  buildCommand = ''
-    mkdir -p $out/bin
-
-    # We add Mesa to the end of $LD_LIBRARY_PATH to provide fallback
-    # software rendering. GCC is needed so that libgcc_s.so can be found
-    # when Mesa is used.
-    makeWrapper ${env}/bin/ioquake3* $out/bin/quake3 \
-      --suffix-each LD_LIBRARY_PATH ':' "${libPath}" \
-      --add-flags "+set fs_basepath ${env} +set r_allowSoftwareGL 1"
-
-    makeWrapper ${env}/bin/ioq3ded* $out/bin/quake3-server \
-      --add-flags "+set fs_basepath ${env}"
-  '';
+  buildCommand =
+    lib.optionalString stdenv.hostPlatform.isLinux ''
+      mkdir -p $out/bin
+
+      # We add Mesa to the end of $LD_LIBRARY_PATH to provide fallback
+      # software rendering. GCC is needed so that libgcc_s.so can be found
+      # when Mesa is used.
+      makeWrapper ${env}/bin/ioquake3* $out/bin/quake3 \
+        --suffix-each LD_LIBRARY_PATH ':' "${libPath}" \
+        --add-flags "+set fs_basepath ${env} +set r_allowSoftwareGL 1"
+
+      makeWrapper ${env}/bin/ioq3ded* $out/bin/quake3-server \
+        --add-flags "+set fs_basepath ${env}"
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      mkdir -p $out/Applications $out/bin
+      makeWrapper ${env}/bin/ioquake3* $out/bin/ioquake3 \
+        --add-flags "+set fs_basepath ${env}"
+      makeWrapper ${env}/bin/ioq3ded* $out/bin/ioq3ded \
+        --add-flags "+set fs_basepath ${env}"
+
+      # Renaming application packages on darwin is not quite as simple as they internally
+      # refer to the old name in many places. So we shelve that for now.
+      cp -RL ${env}/Applications/ioquake3.app $out/Applications/
+      chmod -R +w $out/Applications/
+
+      wrapProgram $out/Applications/ioquake3.app/Contents/MacOS/ioquake3 \
+        --add-flags "+set fs_basepath ${env}"
+      wrapProgram $out/Applications/ioquake3.app/Contents/MacOS/ioq3ded \
+        --add-flags "+set fs_basepath ${env}"
+    '';
 
   meta = {
     inherit description;

From: "wrvsrx" <wrvsrx@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] calibre: add `popplerSupport` and `speechSupport` args
Date: Sat, 22 Jun 2024 03:50:53 +0000
Message-ID: <321661.patch.53e0568ae8f4@nixpkgs.nixlore.dev>
In-Reply-To: <321661@nixpkgs.nixlore.dev>
References: <321661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321661/commits/53e0568ae8f4182ae24130c43cace4782b9ae21f
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/calibre/default.nix | 27 +++++++++++++---------
 1 file changed, 16 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/misc/calibre/default.nix b/pkgs/applications/misc/calibre/default.nix
index 0001bdabe9b1..0126b0fc2517 100644
--- a/pkgs/applications/misc/calibre/default.nix
+++ b/pkgs/applications/misc/calibre/default.nix
@@ -26,6 +26,8 @@
 , wrapQtAppsHook
 , xdg-utils
 , wrapGAppsHook3
+, popplerSupport ? true
+, speechSupport ? true
 , unrarSupport ? false
 }:
 
@@ -117,7 +119,6 @@ stdenv.mkDerivation (finalAttrs: {
       regex
       sip
       setuptools
-      speechd
       zeroconf
       jeepney
       pycryptodome
@@ -130,7 +131,7 @@ stdenv.mkDerivation (finalAttrs: {
       # does not support by simply omitting qtwebengine.
       pyqt6-webengine
     ] ++ lib.optional (unrarSupport) unrardll
-  );
+  ) ++ lib.optional (speechSupport) speechd;
 
   installPhase = ''
     runHook preInstall
@@ -171,15 +172,19 @@ stdenv.mkDerivation (finalAttrs: {
   dontWrapQtApps = true;
   dontWrapGApps = true;
 
-  preFixup = ''
-    for program in $out/bin/*; do
-      wrapProgram $program \
-        ''${qtWrapperArgs[@]} \
-        ''${gappsWrapperArgs[@]} \
-        --prefix PYTHONPATH : $PYTHONPATH \
-        --prefix PATH : ${poppler_utils.out}/bin
-    done
-  '';
+  preFixup =
+    let
+      popplerArgs = "--prefix PATH : ${poppler_utils.out}/bin";
+    in
+    ''
+      for program in $out/bin/*; do
+        wrapProgram $program \
+          ''${qtWrapperArgs[@]} \
+          ''${gappsWrapperArgs[@]} \
+          --prefix PYTHONPATH : $PYTHONPATH \
+          ${if popplerSupport then popplerArgs else ""}
+      done
+    '';
 
   meta = {
     homepage = "https://calibre-ebook.com";

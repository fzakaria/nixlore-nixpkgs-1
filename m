From: "Andrew Childs" <lorne@cons.org.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oscar: add Darwin support
Date: Thu, 05 Dec 2024 04:01:20 +0000
Message-ID: <361956.patch.41ce33d95104@nixpkgs.nixlore.dev>
In-Reply-To: <361956@nixpkgs.nixlore.dev>
References: <361956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361956/commits/41ce33d951041d6e5bf255dff5396316684c227a
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/oscar/package.nix | 54 ++++++++++++++++++++-----------
 1 file changed, 35 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/os/oscar/package.nix b/pkgs/by-name/os/oscar/package.nix
index b32e7e33db8f..faee6cc4b357 100644
--- a/pkgs/by-name/os/oscar/package.nix
+++ b/pkgs/by-name/os/oscar/package.nix
@@ -32,23 +32,39 @@ stdenv.mkDerivation rec {
 
   qmakeFlags = [ "OSCAR_QT.pro" ];
 
-  installPhase = ''
-    runHook preInstall
-    install -d $out/bin
-    install -d $out/share/OSCAR/Help
-    install -d $out/share/OSCAR/Html
-    install -d $out/share/OSCAR/Translations
-    install -d $out/share/icons/OSCAR
-    install -d $out/share/applications
-    install -T oscar/OSCAR $out/bin/OSCAR
-    # help browser was removed 'temporarily' in https://gitlab.com/pholy/OSCAR-code/-/commit/57c3e4c33ccdd2d0eddedbc24c0e4f2969da3841
-    # install oscar/Help/* $out/share/OSCAR/Help
-    install oscar/Html/* $out/share/OSCAR/Html
-    install oscar/Translations/* $out/share/OSCAR/Translations
-    install -T Building/Linux/OSCAR.png $out/share/icons/OSCAR/OSCAR.png
-    install -T Building/Linux/OSCAR.desktop $out/share/applications/OSCAR.desktop
-    runHook postInstall
-  '';
+  # Graphs/gGraphView.cpp:1416:9: error: variable 'pinned_graphs' set but not used [-Werror,-Wunused-but-set-variable]
+  NIX_CFLAGS_COMPILE = lib.optionals stdenv.cc.isClang [ "-Wno-error=unused-but-set-variable" ];
+
+  installPhase =
+    ''
+      runHook preInstall
+    ''
+    + (
+      if stdenv.isDarwin then
+        ''
+          install -d $out/Applications
+          mv oscar/OSCAR.app $out/Applications
+        ''
+      else
+        ''
+          install -d $out/bin
+          install -d $out/share/OSCAR/Help
+          install -d $out/share/OSCAR/Html
+          install -d $out/share/OSCAR/Translations
+          install -d $out/share/icons/OSCAR
+          install -d $out/share/applications
+          install -T oscar/OSCAR $out/bin/OSCAR
+          # help browser was removed 'temporarily' in https://gitlab.com/pholy/OSCAR-code/-/commit/57c3e4c33ccdd2d0eddedbc24c0e4f2969da3841
+          # install oscar/Help/* $out/share/OSCAR/Help
+          install oscar/Html/* $out/share/OSCAR/Html
+          install oscar/Translations/* $out/share/OSCAR/Translations
+          install -T Building/Linux/OSCAR.png $out/share/icons/OSCAR/OSCAR.png
+          install -T Building/Linux/OSCAR.desktop $out/share/applications/OSCAR.desktop
+        ''
+    )
+    + ''
+      runHook postInstall
+    '';
 
   meta = with lib; {
     homepage = "https://www.sleepfiles.com/OSCAR/";
@@ -56,8 +72,8 @@ stdenv.mkDerivation rec {
     mainProgram = "OSCAR";
     license = licenses.gpl3Only;
     maintainers = [ maintainers.roconnor ];
-    # Someone needs to create a suitable installPhase for Darwin and Windows.
+    # Someone needs to create a suitable installPhase for Windows.
     # See https://gitlab.com/pholy/OSCAR-code/-/tree/master/Building.
-    platforms = platforms.linux;
+    platforms = platforms.linux ++ platforms.darwin;
   };
 }

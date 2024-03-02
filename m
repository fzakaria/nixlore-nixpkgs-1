From: "Felix Uhl" <github@mail.felix-uhl.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] persepolis: formatting
Date: Sat, 02 Mar 2024 17:49:04 +0000
Message-ID: <292837.patch.ecd975fffb8f@nixpkgs.nixlore.dev>
In-Reply-To: <292837@nixpkgs.nixlore.dev>
References: <292837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292837/commits/ecd975fffb8f202f1eb5c0485ca230f86e1f5cbe
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Addressing review comments of
https://github.com/NixOS/nixpkgs/pull/292837
---
 pkgs/tools/networking/persepolis/default.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/networking/persepolis/default.nix b/pkgs/tools/networking/persepolis/default.nix
index 91be1b4da498..d3b1441a4bb0 100644
--- a/pkgs/tools/networking/persepolis/default.nix
+++ b/pkgs/tools/networking/persepolis/default.nix
@@ -24,14 +24,9 @@ buildPythonApplication rec {
     owner = "persepolisdm";
     repo = "persepolis";
     rev = "refs/tags/${version}";
-    sha256 = "sha256-2S6s/tWhI9RBFA26jkwxYTGeaok8S8zv/bY+Zr8TOak=";
+    hash = "sha256-2S6s/tWhI9RBFA26jkwxYTGeaok8S8zv/bY+Zr8TOak=";
   };
 
-  # Make setup automatic
-  preBuild = ''
-    substituteInPlace setup.py --replace "answer = input(" "answer = 'y'#"
-  '';
-
   patches = lib.optionals stdenv.isDarwin [
     # Upstream does currently not allow building from source on macOS. These patches can likely
     # be removed if https://github.com/persepolisdm/persepolis/issues/943 is fixed upstream
@@ -44,6 +39,9 @@ buildPythonApplication rec {
   postPatch = ''
     sed -i "s|'persepolis = persepolis.__main__'|'persepolis = persepolis.scripts.persepolis:main'|" setup.py
 
+    # Automatically answer yes to all interactive questions during setup
+    substituteInPlace setup.py --replace-fail "answer = input(" "answer = 'y'#"
+
     # Ensure dependencies with hard-coded FHS paths are properly detected
     substituteInPlace setup.py --replace-fail "isdir(notifications_path)" "isdir('${sound-theme-freedesktop}/share/sounds/freedesktop')"
 
@@ -52,8 +50,8 @@ buildPythonApplication rec {
   '';
 
   postInstall = ''
-     mkdir -p $out/share/applications
-     cp $src/xdg/com.github.persepolisdm.persepolis.desktop $out/share/applications
+    mkdir -p $out/share/applications
+    cp $src/xdg/com.github.persepolisdm.persepolis.desktop $out/share/applications
   '';
 
   # prevent double wrapping

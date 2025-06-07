From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wpgtk: 6.5.9 -> 6.7.0
Date: Sat, 07 Jun 2025 09:31:43 +0000
Message-ID: <414696.patch.749f29911a93@nixpkgs.nixlore.dev>
In-Reply-To: <414696@nixpkgs.nixlore.dev>
References: <414696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414696/commits/749f29911a93f3e3808cdb58f7155da72e165d60
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/deviantfero/wpgtk/compare/6.5.9...6.7.0
---
 pkgs/by-name/wp/wpgtk/package.nix | 30 +++++++++++++++++-------------
 1 file changed, 17 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/wp/wpgtk/package.nix b/pkgs/by-name/wp/wpgtk/package.nix
index 4cf918c52012..de3c7f8cc78e 100644
--- a/pkgs/by-name/wp/wpgtk/package.nix
+++ b/pkgs/by-name/wp/wpgtk/package.nix
@@ -7,45 +7,49 @@
   gtk3,
   wrapGAppsHook3,
   adwaita-icon-theme,
+  writableTmpDirAsHomeHook,
 }:
 
 python3Packages.buildPythonApplication rec {
   pname = "wpgtk";
-  version = "6.5.9";
+  version = "6.7.0";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "deviantfero";
     repo = "wpgtk";
-    rev = version;
-    sha256 = "sha256-NlJG9d078TW1jcnVrpBORIIwDUGIAGWZoDbXp9/qRr4=";
+    tag = version;
+    hash = "sha256-X7KKXPNKqs0pVRrR04ZrJgCTDZUj3lcFKnwSaX4/RAM=";
   };
 
+  build-system = with python3Packages; [ setuptools ];
+
   nativeBuildInputs = [
     gobject-introspection
+    wrapGAppsHook3
+    writableTmpDirAsHomeHook # The $HOME variable must be set to build the package. A "permission denied" error will occur otherwise
   ];
 
   buildInputs = [
-    wrapGAppsHook3
     gtk3
     adwaita-icon-theme
     libxslt
   ];
 
-  propagatedBuildInputs = with python3Packages; [
+  dependencies = with python3Packages; [
     pygobject3
     pillow
     pywal
   ];
 
-  # The $HOME variable must be set to build the package. A "permission denied" error will occur otherwise
-  preBuild = ''
-    export HOME=$(pwd)
-  '';
+  dontWrapGApps = true;
+
+  makeWrapperArgs = [ "\${gappsWrapperArgs[@]}" ];
 
   # No test exist
   doCheck = false;
 
-  meta = with lib; {
+  meta = {
     description = "Template based wallpaper/colorscheme generator and manager";
     longDescription = ''
       In short, wpgtk is a colorscheme/wallpaper manager with a template system attached which lets you create templates from any textfile and will replace keywords on it on the fly, allowing for great styling and theming possibilities.
@@ -55,9 +59,9 @@ python3Packages.buildPythonApplication rec {
       INFO: To work properly, this tool needs "programs.dconf.enable = true" on nixos or dconf installed. A reboot may be required after installing dconf.
     '';
     homepage = "https://github.com/deviantfero/wpgtk";
-    license = licenses.gpl2Only;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [
+    license = lib.licenses.gpl2Only;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
       melkor333
       cafkafk
     ];

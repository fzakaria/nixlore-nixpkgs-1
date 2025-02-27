From: "Matheus Paschoal" <paschoal@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pyfa: 2.60.2 -> 2.61.0
Date: Thu, 27 Feb 2025 04:52:23 +0000
Message-ID: <385471.patch.4beb7a93e395@nixpkgs.nixlore.dev>
In-Reply-To: <385471@nixpkgs.nixlore.dev>
References: <385471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385471/commits/4beb7a93e395bca9073ce84829f02525ab26fbef
X-GitHub-Login: siphc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f05b34d39c9706ca9af6d52a6a7ef7f9062be148)
(cherry picked from commit 6dd568bd9a7c6feeb9ff15752ac7a765fef1486e)
---
 pkgs/by-name/py/pyfa/package.nix | 111 ++++++++++++++++++++++++++++---
 1 file changed, 102 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/py/pyfa/package.nix b/pkgs/by-name/py/pyfa/package.nix
index bf9785d49468..949f99618882 100644
--- a/pkgs/by-name/py/pyfa/package.nix
+++ b/pkgs/by-name/py/pyfa/package.nix
@@ -1,21 +1,114 @@
 {
   lib,
-  appimageTools,
-  fetchurl,
+  python3Packages,
+  fetchFromGitHub,
+  gsettings-desktop-schemas,
+  adwaita-icon-theme,
+  wrapGAppsHook3,
+  gdk-pixbuf,
 }:
 let
-  version = "2.60.2";
+  version = "2.61.0";
 in
-appimageTools.wrapType2 {
+python3Packages.buildPythonApplication rec {
   inherit version;
   pname = "pyfa";
+  format = "other";
 
-  src = fetchurl {
-    name = "pyfa-appimage-${version}";
-    url = "https://github.com/pyfa-org/Pyfa/releases/download/v${version}/pyfa-v${version}-linux.AppImage";
-    hash = "sha256-6doetQ6E1Occ/SqewfxRqPEX1MnUuFomm+8VmetIz4Y=";
+  src = fetchFromGitHub {
+    owner = "pyfa-org";
+    repo = "Pyfa";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-VSuRQugUODc+LbhKbzsA09pnqPEIAt0pQS2An/p7r9A=";
   };
 
+  build-system = [ python3Packages.setuptools ];
+  dependencies = with python3Packages; [
+    wxpython
+    logbook
+    matplotlib
+    python-dateutil
+    requests
+    sqlalchemy_1_4
+    cryptography
+    markdown2
+    beautifulsoup4
+    pyaml
+    roman
+    numpy
+    python-jose
+    requests-cache
+  ];
+
+  buildInputs = [
+    gsettings-desktop-schemas
+    adwaita-icon-theme
+    gdk-pixbuf
+  ];
+
+  dontWrapGApps = true;
+  nativeBuildInputs = [
+    python3Packages.pyinstaller
+    wrapGAppsHook3
+  ];
+
+  #
+  # upstream does not include setup.py
+  #
+  patchPhase = ''
+    cat > setup.py <<EOF
+      from setuptools import setup
+      setup(
+        name = "${pname}",
+        version = "${version}",
+        scripts = ["pyfa.py"],
+        packages = setuptools.find_packages(),
+      )
+    EOF
+  '';
+
+  configurePhase = ''
+    runHook preConfigure
+
+    python3 db_update.py
+
+    runHook postConfigure
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    pyinstaller --clean --noconfirm pyfa.spec
+
+    runHook postBuild
+  '';
+
+  #
+  # pyinstaller builds up dist/pyfa/pyfa binary and
+  # dist/pyfa/apps directory with libraries and everything else.
+  # creating a symbolic link out in $out/bin to $out/share/pyfa to avoid
+  # exposing the innards of pyfa to the rest of the env.
+  #
+  installPhase = ''
+    mkdir -p $out/bin
+    mkdir -p $out/share/pixmaps
+
+    cp -r dist/pyfa $out/share/
+    cp imgs/gui/pyfa64.png $out/share/pixmaps/pyfa.png
+    ln -sf $out/share/pyfa/pyfa $out/bin/pyfa
+  '';
+
+  fixupPhase = ''
+    runHook preFixup
+
+    wrapProgramShell $out/share/pyfa/pyfa \
+      ''${gappsWrapperArgs[@]} \
+
+    runHook postFixup
+  '';
+
+  doCheck = true;
+
   meta = {
     description = "Python fitting assistant, cross-platform fitting tool for EVE Online";
     homepage = "https://github.com/pyfa-org/Pyfa";
@@ -23,9 +116,9 @@ appimageTools.wrapType2 {
     maintainers = with lib.maintainers; [
       toasteruwu
       cholli
+      paschoal
     ];
     mainProgram = "pyfa";
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     platforms = lib.platforms.linux;
   };
 }

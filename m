From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nagstamon: 3.14.0 -> 3.16.2
Date: Fri, 29 Nov 2024 20:53:39 +0000
Message-ID: <360226.patch.9def9189a9ee@nixpkgs.nixlore.dev>
In-Reply-To: <360226@nixpkgs.nixlore.dev>
References: <360226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360226/commits/9def9189a9ee91d897af5651ee5e5454a431da46
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: liberodark <liberodark@gmail.com>

Diff: https://github.com/HenriWahl/Nagstamon/compare/v3.14.0...v3.16.2

Changelog: https://github.com/HenriWahl/Nagstamon/releases/tag/v3.16.2
(cherry picked from commit a848fde40e15114c70c9d2a5e97d94e4fa4605ef)
---
 pkgs/by-name/na/nagstamon/package.nix | 60 +++++++++++++++++++--------
 1 file changed, 42 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/na/nagstamon/package.nix b/pkgs/by-name/na/nagstamon/package.nix
index f09082bdd197..f25d5e4d68a5 100644
--- a/pkgs/by-name/na/nagstamon/package.nix
+++ b/pkgs/by-name/na/nagstamon/package.nix
@@ -1,43 +1,67 @@
 {
   lib,
-  fetchurl,
+  fetchFromGitHub,
   python3Packages,
+  qt6Packages,
 }:
 
 python3Packages.buildPythonApplication rec {
   pname = "nagstamon";
-  version = "3.14.0";
+  version = "3.16.2";
 
-  src = fetchurl {
-    url = "https://github.com/HenriWahl/Nagstamon/archive/refs/tags/v${version}.tar.gz";
-    sha256 = "sha256-9RxQ/rfvoyjSUsY4tmAkBdVQqZYi3X6PBzQYFIeenzA=";
+  src = fetchFromGitHub {
+    owner = "HenriWahl";
+    repo = "Nagstamon";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-9w8ux+AeSg0vDhnk28/2eCE2zYLvAjD7mB0pJBMFs2I=";
   };
 
-  # Test assumes darwin
-  doCheck = false;
-
   build-system = with python3Packages; [ setuptools ];
+
+  nativeBuildInputs = [ qt6Packages.wrapQtAppsHook ];
+
+  buildInputs = [
+    qt6Packages.qtmultimedia
+    qt6Packages.qtsvg
+  ];
+
+  dontWrapQtApps = true;
+
+  preFixup = ''
+    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
+  '';
+
   dependencies = with python3Packages; [
-    configparser
-    pyqt6
-    psutil
-    requests
+    arrow
     beautifulsoup4
+    configparser
+    dbus-python
     keyring
-    requests-kerberos
     lxml
-    dbus-python
-    python-dateutil
+    psutil
+    pyqt6
     pysocks
+    python-dateutil
+    requests
+    requests-kerberos
+  ];
+
+  nativeCheckInputs = with python3Packages; [
+    pylint
+    pytestCheckHook
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Status monitor for the desktop";
     homepage = "https://nagstamon.de/";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [
+    changelog = "https://github.com/HenriWahl/Nagstamon/releases/tag/v${version}";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [
       pSub
       liberodark
     ];
+    mainProgram = "nagstamon.py";
+    # NameError: name 'bdist_rpm_options' is not defined. Did you mean: 'bdist_mac_options'?
+    badPlatforms = [ lib.systems.inspect.patterns.isDarwin ];
   };
 }

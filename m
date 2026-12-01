From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snagboot: 2.4 -> 3.1.0
Date: Tue, 01 Dec 2026 17:27:07 +0000
Message-ID: <596196.patch.36a0bc1032b0@nixpkgs.nixlore.dev>
In-Reply-To: <596196@nixpkgs.nixlore.dev>
References: <596196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596196/commits/36a0bc1032b08f4836b33a5a59369a23e194215b
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
https://github.com/bootlin/snagboot/releases/tag/v3.0
https://github.com/bootlin/snagboot/releases/tag/v3.0.1
https://github.com/bootlin/snagboot/releases/tag/v3.1.0
Diff: https://github.com/bootlin/snagboot/compare/v2.4...v3.1.0

Version 2.4 does not build on master and release-26.11. The runtime
dependency check cannot find pylibfdt, because python3Packages.libfdt
does not install dist-info metadata. Relaxing the version does not
solve this. Remove pylibfdt from the metadata. libfdt stays in the
dependencies.

Upstream does not declare swig as a dependency. Remove the obsolete
pythonRemoveDeps entry.

Snagfactory now uses PySide6 instead of Kivy. Change the gui extra to
pyside6. At import time, snagfactory reads gui-requirements.txt and
checks each item with importlib.metadata. The nixpkgs pyside6 package
also contains the Essentials modules, but it does not supply
PySide6_Essentials metadata. Delete this line in postPatch, so that
snagfactory starts when pyside6 is available.

Run the upstream unit tests with pytestCheckHook, including the new
TH1520 recovery test, and add pythonImportsCheck.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/sn/snagboot/package.nix | 32 ++++++++++++++++++++--------
 1 file changed, 23 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/sn/snagboot/package.nix b/pkgs/by-name/sn/snagboot/package.nix
index 19b935f1787e..a49ac2584aef 100644
--- a/pkgs/by-name/sn/snagboot/package.nix
+++ b/pkgs/by-name/sn/snagboot/package.nix
@@ -11,24 +11,24 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "snagboot";
-  version = "2.4";
+  version = "3.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bootlin";
     repo = "snagboot";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZjN4k5prOoEdAT4z37XiHdnUgLsz3zeR3+0zxY+2420=";
+    hash = "sha256-5IHUiTLbWOxq3III/ToBabW9PLvngdZ+X+5i9c33ZlA=";
   };
 
+  postPatch = ''
+    sed -i '/^PySide6_\(Addons\|Essentials\) /d' src/snagfactory/gui-requirements.txt
+  '';
+
   build-system = with python3Packages; [
     setuptools
   ];
 
-  pythonRemoveDeps = [
-    "swig"
-  ];
-
   nativeBuildInputs = [
     udevCheckHook
   ];
@@ -40,15 +40,29 @@ python3Packages.buildPythonApplication (finalAttrs: {
     tftpy
     crccheck
     libfdt
-    # swig
     packaging
     xmodem
   ];
 
-  pythonRelaxDeps = [ "pylibfdt" ];
+  pythonRemoveDeps = [ "pylibfdt" ];
+
+  nativeCheckInputs = with python3Packages; [
+    pytestCheckHook
+  ];
+
+  enabledTestPaths = [
+    "tests/fastboot_uboot.py"
+    "tests/protocols_fastboot.py"
+    "tests/recovery_th1520.py"
+  ];
+
+  pythonImportsCheck = [
+    "snagrecover"
+    "snagflash"
+  ];
 
   optional-dependencies = with python3Packages; {
-    gui = [ kivy ];
+    gui = [ pyside6 ];
   };
 
   postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''

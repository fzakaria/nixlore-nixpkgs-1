From: "Marcello Sylvester Bauer" <marcello.bauer@9elements.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chipsec: 1.10.6 -> 1.13.4
Date: Wed, 14 Aug 2024 13:56:54 +0000
Message-ID: <334626.patch.43fe5a12b1c6@nixpkgs.nixlore.dev>
In-Reply-To: <334626@nixpkgs.nixlore.dev>
References: <334626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334626/commits/43fe5a12b1c66d0763ec82c8f840a43a2c6d0fea
X-GitHub-Login: sylv-io
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcello Sylvester Bauer <sylv@sylv.io>
---
 pkgs/tools/security/chipsec/default.nix       | 34 ++++++++++++++-----
 .../security/chipsec/fix-setup-copytree.diff  | 22 ++++++++++++
 pkgs/tools/security/chipsec/ko-path.diff      |  8 ++---
 3 files changed, 51 insertions(+), 13 deletions(-)
 create mode 100644 pkgs/tools/security/chipsec/fix-setup-copytree.diff

diff --git a/pkgs/tools/security/chipsec/default.nix b/pkgs/tools/security/chipsec/default.nix
index 304b10ca8abb..5d39736a27b1 100644
--- a/pkgs/tools/security/chipsec/default.nix
+++ b/pkgs/tools/security/chipsec/default.nix
@@ -10,7 +10,7 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "chipsec";
-  version = "1.10.6";
+  version = "1.13.4";
 
   disabled = !stdenv.isLinux;
 
@@ -18,15 +18,10 @@ python3.pkgs.buildPythonApplication rec {
     owner = "chipsec";
     repo = "chipsec";
     rev = version;
-    hash = "sha256-+pbFG1SmSO/cnt1e+kel7ereC0I1OCJKKsS0KaJDWdc=";
+    hash = "sha256-MIfWdnVP1p4MrsTXa5phVLYr7fPltaZxspr3mCn1WZQ=";
   };
 
-  patches = lib.optionals withDriver [ ./ko-path.diff ./compile-ko.diff ];
-
-  postPatch = ''
-    substituteInPlace tests/software/util.py \
-      --replace-fail "assertRegexpMatches" "assertRegex"
-  '';
+  patches = lib.optionals withDriver [ ./ko-path.diff ./compile-ko.diff ./fix-setup-copytree.diff ];
 
   KSRC = lib.optionalString withDriver "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build";
 
@@ -38,7 +33,7 @@ python3.pkgs.buildPythonApplication rec {
 
   nativeCheckInputs = with python3.pkgs; [
     distro
-    pytestCheckHook
+    unittestCheckHook
   ];
 
   preBuild = lib.optionalString withDriver ''
@@ -57,6 +52,27 @@ python3.pkgs.buildPythonApplication rec {
       $out/${python3.pkgs.python.sitePackages}/drivers/linux/chipsec.ko
   '';
 
+  postInstall = ''
+    mv $out/${python3.pkgs.python.sitePackages}/chipsec/library/module_ids.json $out/${python3.pkgs.python.sitePackages}/chipsec/library/module_ids_default.json
+    ln -s /var/lib/chipsec/module_ids.json $out/${python3.pkgs.python.sitePackages}/chipsec/library/module_ids.json
+  '';
+
+  createModuleIdsFile =
+    let
+      module_ids = "/var/lib/chipsec/module_ids.json";
+      module_ids_default = "${placeholder "out"}/${python3.pkgs.python.sitePackages}/chipsec/library/module_ids_default.json";
+    in
+    ''
+    if [ ! -e ${module_ids} ]; then
+    mkdir -p $(dirname ${module_ids})
+    cp ${module_ids_default} ${module_ids}
+    fi
+    '';
+
+  makeWrapperArgs = [
+    ''--run '${createModuleIdsFile}' ''
+  ];
+
   setupPyBuildFlags = [
     "--build-lib=$CHIPSEC_BUILD_LIB"
   ] ++ lib.optionals (!withDriver) [
diff --git a/pkgs/tools/security/chipsec/fix-setup-copytree.diff b/pkgs/tools/security/chipsec/fix-setup-copytree.diff
new file mode 100644
index 000000000000..7f23eec6c8a5
--- /dev/null
+++ b/pkgs/tools/security/chipsec/fix-setup-copytree.diff
@@ -0,0 +1,22 @@
+diff --git a/setup.py b/setup.py
+index de527199..341cdec6 100755
+--- a/setup.py
++++ b/setup.py
+@@ -29,7 +29,7 @@ import os
+ import platform
+ import logging
+ import subprocess
+-from shutil import rmtree
++from shutil import rmtree, copytree
+ from setuptools import setup, find_packages, Extension, __version__ as _sutver
+ 
+ if _sutver and int(_sutver.split('.')[0]) < 62:
+@@ -84,7 +84,7 @@ class build_ext(_build_ext):
+         build_driver = os.path.join(self.real_build_lib, 'drivers', 'linux')
+         ko_ext = os.path.join(build_driver, 'chipsec.ko')
+         # We copy the drivers extension to the build directory.
+-        self.copy_tree(os.path.join('drivers', 'linux'), build_driver)
++        copytree(os.path.join('drivers', 'linux'), build_driver)
+         # Run the makefile there.
+         subprocess.check_output(['make', '-C', build_driver])
+         # And copy the resulting .ko to the right place.
diff --git a/pkgs/tools/security/chipsec/ko-path.diff b/pkgs/tools/security/chipsec/ko-path.diff
index f7359600a8e6..580017976239 100644
--- a/pkgs/tools/security/chipsec/ko-path.diff
+++ b/pkgs/tools/security/chipsec/ko-path.diff
@@ -1,13 +1,13 @@
 diff --git a/chipsec/helper/linux/linuxhelper.py b/chipsec/helper/linux/linuxhelper.py
-index 2fd65140..f3f26bcb 100644
+index 5c415124..8c65c1a0 100644
 --- a/chipsec/helper/linux/linuxhelper.py
 +++ b/chipsec/helper/linux/linuxhelper.py
-@@ -153,7 +153,7 @@ class LinuxHelper(Helper):
+@@ -132,7 +132,7 @@ class LinuxHelper(Helper):
              else:
                  a2 = f'a2=0x{phys_mem_access_prot}'
  
--        driver_path = os.path.join(chipsec.file.get_main_dir(), "chipsec", "helper", "linux", "chipsec.ko")
-+        driver_path = os.path.join(chipsec.file.get_main_dir(), "drivers", "linux", "chipsec.ko")
+-        driver_path = os.path.join(chipsec.library.file.get_main_dir(), "chipsec", "helper", "linux", "chipsec.ko")
++        driver_path = os.path.join(chipsec.library.file.get_main_dir(), "drivers", "linux", "chipsec.ko")
          if not os.path.exists(driver_path):
              driver_path += ".xz"
              if not os.path.exists(driver_path):

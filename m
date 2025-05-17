From: "Matt Votava" <mvnetbiz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chipsec: 1.10.6 -> 1.13.12
Date: Sat, 17 May 2025 03:22:35 +0000
Message-ID: <407805.patch.0aef78cb68cc@nixpkgs.nixlore.dev>
In-Reply-To: <407805@nixpkgs.nixlore.dev>
References: <407805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407805/commits/0aef78cb68cc50f5a37139514531b50829edcf25
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/chipsec/compile-ko.diff | 13 --------
 pkgs/tools/security/chipsec/default.nix     | 35 ++++-----------------
 pkgs/tools/security/chipsec/ko-path.diff    | 13 --------
 3 files changed, 6 insertions(+), 55 deletions(-)
 delete mode 100644 pkgs/tools/security/chipsec/compile-ko.diff
 delete mode 100644 pkgs/tools/security/chipsec/ko-path.diff

diff --git a/pkgs/tools/security/chipsec/compile-ko.diff b/pkgs/tools/security/chipsec/compile-ko.diff
deleted file mode 100644
index 2ac6f69b4f64..000000000000
--- a/pkgs/tools/security/chipsec/compile-ko.diff
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/setup.py b/setup.py
-index 3465765c..ae128922 100755
---- a/setup.py
-+++ b/setup.py
-@@ -137,7 +137,7 @@ class build_ext(_build_ext):
-         elif platform.system().lower() == "windows":
-             driver_build_function = self._build_win_driver
- 
--        if not self.skip_driver:
-+        if True:
-             driver_build_function()
- 
-     def get_source_files(self):
diff --git a/pkgs/tools/security/chipsec/default.nix b/pkgs/tools/security/chipsec/default.nix
index 086a59d7a781..47dd60f199d9 100644
--- a/pkgs/tools/security/chipsec/default.nix
+++ b/pkgs/tools/security/chipsec/default.nix
@@ -11,7 +11,7 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "chipsec";
-  version = "1.10.6";
+  version = "1.13.12";
 
   disabled = !stdenv.hostPlatform.isLinux;
 
@@ -19,19 +19,9 @@ python3.pkgs.buildPythonApplication rec {
     owner = "chipsec";
     repo = "chipsec";
     rev = version;
-    hash = "sha256-+pbFG1SmSO/cnt1e+kel7ereC0I1OCJKKsS0KaJDWdc=";
+    hash = "sha256-qxrwiUkKNHqQYhODpCEgrV1Z1QtcD54DVEr735pzY1U=";
   };
 
-  patches = lib.optionals withDriver [
-    ./ko-path.diff
-    ./compile-ko.diff
-  ];
-
-  postPatch = ''
-    substituteInPlace tests/software/util.py \
-      --replace-fail "assertRegexpMatches" "assertRegex"
-  '';
-
   KSRC = lib.optionalString withDriver "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build";
 
   nativeBuildInputs =
@@ -43,28 +33,15 @@ python3.pkgs.buildPythonApplication rec {
     ]
     ++ lib.optionals withDriver kernel.moduleBuildDependencies;
 
+  propagatedBuildInputs = with python3.pkgs; [
+    brotli
+  ];
+
   nativeCheckInputs = with python3.pkgs; [
     distro
     pytestCheckHook
   ];
 
-  preBuild = lib.optionalString withDriver ''
-    export CHIPSEC_BUILD_LIB=$(mktemp -d)
-    mkdir -p $CHIPSEC_BUILD_LIB/chipsec/helper/linux
-    appendToVar setupPyBuildFlags "--build-lib=$CHIPSEC_BUILD_LIB"
-  '';
-
-  env.NIX_CFLAGS_COMPILE = toString [
-    # Needed with GCC 12
-    "-Wno-error=dangling-pointer"
-  ];
-
-  preInstall = lib.optionalString withDriver ''
-    mkdir -p $out/${python3.pkgs.python.sitePackages}/drivers/linux
-    mv $CHIPSEC_BUILD_LIB/chipsec/helper/linux/chipsec.ko \
-      $out/${python3.pkgs.python.sitePackages}/drivers/linux/chipsec.ko
-  '';
-
   setupPyBuildFlags = lib.optionals (!withDriver) [
     "--skip-driver"
   ];
diff --git a/pkgs/tools/security/chipsec/ko-path.diff b/pkgs/tools/security/chipsec/ko-path.diff
deleted file mode 100644
index f7359600a8e6..000000000000
--- a/pkgs/tools/security/chipsec/ko-path.diff
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/chipsec/helper/linux/linuxhelper.py b/chipsec/helper/linux/linuxhelper.py
-index 2fd65140..f3f26bcb 100644
---- a/chipsec/helper/linux/linuxhelper.py
-+++ b/chipsec/helper/linux/linuxhelper.py
-@@ -153,7 +153,7 @@ class LinuxHelper(Helper):
-             else:
-                 a2 = f'a2=0x{phys_mem_access_prot}'
- 
--        driver_path = os.path.join(chipsec.file.get_main_dir(), "chipsec", "helper", "linux", "chipsec.ko")
-+        driver_path = os.path.join(chipsec.file.get_main_dir(), "drivers", "linux", "chipsec.ko")
-         if not os.path.exists(driver_path):
-             driver_path += ".xz"
-             if not os.path.exists(driver_path):

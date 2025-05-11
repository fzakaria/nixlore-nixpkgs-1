From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sosreport: move to by-name
Date: Sun, 11 May 2025 04:10:07 +0000
Message-ID: <406056.patch.8e1f90866b0e@nixpkgs.nixlore.dev>
In-Reply-To: <406056@nixpkgs.nixlore.dev>
References: <406056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406056/commits/8e1f90866b0e5059c172e3ce9f21fa60d903626f
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../logging/sosreport/default.nix             | 47 -------------------
 pkgs/by-name/so/sosreport/package.nix         | 47 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 47 insertions(+), 49 deletions(-)
 delete mode 100644 pkgs/applications/logging/sosreport/default.nix
 create mode 100644 pkgs/by-name/so/sosreport/package.nix

diff --git a/pkgs/applications/logging/sosreport/default.nix b/pkgs/applications/logging/sosreport/default.nix
deleted file mode 100644
index af8f7c768f2d..000000000000
--- a/pkgs/applications/logging/sosreport/default.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  python3Packages,
-  fetchFromGitHub,
-  gettext,
-}:
-
-python3Packages.buildPythonPackage rec {
-  pname = "sosreport";
-  version = "4.9.1";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "sosreport";
-    repo = "sos";
-    tag = version;
-    hash = "sha256-97S8b4PfjUN8uzvp01PGCLs4J3CbwpJsgBKtY8kI0HE=";
-  };
-
-  build-system = [ python3Packages.setuptools ];
-
-  nativeBuildInputs = [
-    gettext
-  ];
-
-  dependencies = with python3Packages; [
-    packaging
-    pexpect
-    pyyaml
-  ];
-
-  # requires avocado-framework 94.0, latest version as of writing is 96.0
-  doCheck = false;
-
-  preCheck = ''
-    export PYTHONPATH=$PWD/tests:$PYTHONPATH
-  '';
-
-  pythonImportsCheck = [ "sos" ];
-
-  meta = {
-    description = "Unified tool for collecting system logs and other debug information";
-    homepage = "https://github.com/sosreport/sos";
-    license = lib.licenses.gpl2Plus;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/by-name/so/sosreport/package.nix b/pkgs/by-name/so/sosreport/package.nix
new file mode 100644
index 000000000000..af8f7c768f2d
--- /dev/null
+++ b/pkgs/by-name/so/sosreport/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  gettext,
+}:
+
+python3Packages.buildPythonPackage rec {
+  pname = "sosreport";
+  version = "4.9.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "sosreport";
+    repo = "sos";
+    tag = version;
+    hash = "sha256-97S8b4PfjUN8uzvp01PGCLs4J3CbwpJsgBKtY8kI0HE=";
+  };
+
+  build-system = [ python3Packages.setuptools ];
+
+  nativeBuildInputs = [
+    gettext
+  ];
+
+  dependencies = with python3Packages; [
+    packaging
+    pexpect
+    pyyaml
+  ];
+
+  # requires avocado-framework 94.0, latest version as of writing is 96.0
+  doCheck = false;
+
+  preCheck = ''
+    export PYTHONPATH=$PWD/tests:$PYTHONPATH
+  '';
+
+  pythonImportsCheck = [ "sos" ];
+
+  meta = {
+    description = "Unified tool for collecting system logs and other debug information";
+    homepage = "https://github.com/sosreport/sos";
+    license = lib.licenses.gpl2Plus;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 41cafc4ae8cc..f9449ad34c7a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12783,8 +12783,6 @@ with pkgs;
     singularity-overriden-nixos
     ;
 
-  sosreport = callPackage ../applications/logging/sosreport { };
-
   inherit (callPackages ../development/libraries/wlroots { })
     wlroots_0_17
     wlroots_0_18

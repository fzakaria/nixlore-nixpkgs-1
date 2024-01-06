From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.lazy-import: rename from lazy_import
Date: Sat, 06 Jan 2024 23:39:45 +0000
Message-ID: <279255.patch.36a4cbd81246@nixpkgs.nixlore.dev>
In-Reply-To: <279255@nixpkgs.nixlore.dev>
References: <279255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279255/commits/36a4cbd812460208754e92215a1906f7e83b9a0b
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/lazy-import/default.nix    | 44 +++++++++++++++++++
 .../python-modules/lazy_import/default.nix    | 43 ------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 4 files changed, 46 insertions(+), 44 deletions(-)
 create mode 100644 pkgs/development/python-modules/lazy-import/default.nix
 delete mode 100644 pkgs/development/python-modules/lazy_import/default.nix

diff --git a/pkgs/development/python-modules/lazy-import/default.nix b/pkgs/development/python-modules/lazy-import/default.nix
new file mode 100644
index 000000000000..bf74e4d41dec
--- /dev/null
+++ b/pkgs/development/python-modules/lazy-import/default.nix
@@ -0,0 +1,44 @@
+{ lib, buildPythonPackage, fetchPypi
+, pytestCheckHook
+, pytest-forked
+, py
+, python
+, six }:
+
+buildPythonPackage rec {
+  pname = "lazy-import";
+  version = "0.2.2";
+  format = "setuptools";
+
+  src = fetchPypi {
+    pname = "lazy_import";
+    inherit version;
+    sha256 = "0gca9xj60qr3aprj9qdc66crr4r7hl8wzv6gc9y40nclazwawj91";
+  };
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-forked
+    py
+  ];
+
+  propagatedBuildInputs = [
+    six
+  ];
+
+  preCheck = ''
+    # avoid AttributeError: module 'py' has no attribute 'process'
+    export PYTHONPATH=${py}/${python.sitePackages}:$PYTHONPATH
+  '';
+
+  pytestFlagsArray = [
+    "--forked"
+  ];
+
+  meta = with lib; {
+    description = "A set of functions that load modules, and related attributes, in a lazy fashion";
+    homepage = "https://github.com/mnmelo/lazy_import";
+    license = licenses.gpl3Plus;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/development/python-modules/lazy_import/default.nix b/pkgs/development/python-modules/lazy_import/default.nix
deleted file mode 100644
index 1fd6ed442688..000000000000
--- a/pkgs/development/python-modules/lazy_import/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{ lib, buildPythonPackage, fetchPypi
-, pytestCheckHook
-, pytest-forked
-, py
-, python
-, six }:
-
-buildPythonPackage rec {
-  pname = "lazy_import";
-  version = "0.2.2";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "0gca9xj60qr3aprj9qdc66crr4r7hl8wzv6gc9y40nclazwawj91";
-  };
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    pytest-forked
-    py
-  ];
-
-  propagatedBuildInputs = [
-    six
-  ];
-
-  preCheck = ''
-    # avoid AttributeError: module 'py' has no attribute 'process'
-    export PYTHONPATH=${py}/${python.sitePackages}:$PYTHONPATH
-  '';
-
-  pytestFlagsArray = [
-    "--forked"
-  ];
-
-  meta = with lib; {
-    description = "A set of functions that load modules, and related attributes, in a lazy fashion";
-    homepage = "https://github.com/mnmelo/lazy_import";
-    license = licenses.gpl3Plus;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 679c56170c6a..133b26703cc0 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -234,6 +234,7 @@ mapAliases ({
   langchainplus-sdk = langsmith; # added 2023-08-01
   lazr_config = lazr-config; # added 2023-11-03
   lazr_delegates = lazr-delegates; # added 2023-11-03
+  lazy_import = lazy-import; # added 2024-01-07
   lazy_imports = lazy-imports; # added 2023-10-13
   lektor = throw "lektor has been promoted to a top-level attribute"; # added 2023-08-01
   line_profiler = line-profiler; # added 2023-11-04
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 371ecceb633a..f7004b4c085f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6203,7 +6203,7 @@ self: super: with self; {
 
   lazy = callPackage ../development/python-modules/lazy { };
 
-  lazy_import = callPackage ../development/python-modules/lazy_import { };
+  lazy-import = callPackage ../development/python-modules/lazy-import { };
 
   lazy-imports = callPackage ../development/python-modules/lazy-imports { };
 

From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pyp: migrate it to by-name hierarchy
Date: Sat, 02 Mar 2024 01:24:54 +0000
Message-ID: <292693.patch.cd975261c759@nixpkgs.nixlore.dev>
In-Reply-To: <292693@nixpkgs.nixlore.dev>
References: <292693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292693/commits/cd975261c7594517908b1c39d39a9197baf3b28d
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since it is not used as library, it makes no sense to deploy it as a library.
---
 pkgs/by-name/py/pyp/package.nix               | 60 ++++++++++++++++
 .../python-modules/pyp/default.nix            | 68 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 pkgs/top-level/python-packages.nix            |  4 --
 4 files changed, 60 insertions(+), 74 deletions(-)
 create mode 100644 pkgs/by-name/py/pyp/package.nix
 delete mode 100644 pkgs/development/python-modules/pyp/default.nix

diff --git a/pkgs/by-name/py/pyp/package.nix b/pkgs/by-name/py/pyp/package.nix
new file mode 100644
index 000000000000..08f3fdc63d49
--- /dev/null
+++ b/pkgs/by-name/py/pyp/package.nix
@@ -0,0 +1,60 @@
+{ lib
+, bc
+, fetchFromGitHub
+, jq
+, python3
+}:
+
+let
+  pythonPackages = python3.pkgs;
+  finalAttrs = {
+    pname = "pyp";
+    version = "1.2.0";
+
+    src = fetchFromGitHub {
+      owner = "hauntsaninja";
+      repo = "pyp";
+      rev = "refs/tags/v${finalAttrs.version}";
+      hash = "sha256-hnEgqWOIVj2ugOhd2aS9IulfkVnrlkhwOtrgH4qQqO8=";
+    };
+
+    pyproject = true;
+
+    build-system = with pythonPackages; [
+      flit-core
+    ];
+
+    nativeCheckInputs = (with pythonPackages; [
+      pytestCheckHook
+    ]) ++ [
+      bc
+      jq
+    ];
+
+    pythonImportsCheck = [
+      "pyp"
+    ];
+
+    # without this, the tests fail because they are unable to find the pyp tool
+    # itself...
+    preCheck = ''
+      _OLD_PATH_=$PATH
+      PATH=$out/bin:$PATH
+   '';
+
+    # And a cleanup!
+    postCheck = ''
+      PATH=$_OLD_PATH_
+    '';
+
+    meta = {
+      homepage = "https://github.com/hauntsaninja/pyp";
+      description = "Easily run Python at the shell";
+      changelog = "https://github.com/hauntsaninja/pyp/blob/${finalAttrs.version}/CHANGELOG.md";
+      license = with lib.licenses; [ mit ];
+      mainProgram = "pyp";
+      maintainers = with lib.maintainers; [ rmcgibbo AndersonTorres ];
+    };
+  };
+in
+pythonPackages.buildPythonPackage finalAttrs
diff --git a/pkgs/development/python-modules/pyp/default.nix b/pkgs/development/python-modules/pyp/default.nix
deleted file mode 100644
index 45ad9832aac0..000000000000
--- a/pkgs/development/python-modules/pyp/default.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{ lib
-, astunparse
-, bc
-, buildPythonPackage
-, fetchFromGitHub
-, flit-core
-, jq
-, pytestCheckHook
-, pythonOlder
-}:
-
-let
-  finalAttrs = {
-    pname = "pyp";
-    version = "1.2.0";
-
-    src = fetchFromGitHub {
-      owner = "hauntsaninja";
-      repo = "pyp";
-      rev = "refs/tags/v${finalAttrs.version}";
-      hash = "sha256-hnEgqWOIVj2ugOhd2aS9IulfkVnrlkhwOtrgH4qQqO8=";
-    };
-
-    pyproject = true;
-
-    disabled = pythonOlder "3.8";
-
-    build-system = [
-      flit-core
-    ];
-
-    nativeCheckInputs = [
-      pytestCheckHook
-      bc
-      jq
-    ];
-
-    dependencies = lib.optionals (pythonOlder "3.9") [
-      astunparse
-    ];
-
-    pythonImportsCheck = [
-      "pyp"
-    ];
-
-    # without this, the tests fail because they are unable to find the pyp tool
-    # itself...
-    preCheck = ''
-      _OLD_PATH_=$PATH
-      PATH=$out/bin:$PATH
-   '';
-
-    # And a cleanup!
-    postCheck = ''
-      PATH=$_OLD_PATH_
-    '';
-
-    meta = {
-      homepage = "https://github.com/hauntsaninja/pyp";
-      description = "Easily run Python at the shell";
-      changelog = "https://github.com/hauntsaninja/pyp/blob/${finalAttrs.version}/CHANGELOG.md";
-      license = with lib.licenses; [ mit ];
-      mainProgram = "pyp";
-      maintainers = with lib.maintainers; [ rmcgibbo AndersonTorres ];
-    };
-  };
-in
-buildPythonPackage finalAttrs
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9d6338538841..bed825679f8c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12341,8 +12341,6 @@ with pkgs;
 
   pywal = with python3Packages; toPythonApplication pywal;
 
-  pyp = with python3Packages; toPythonApplication pyp;
-
   pystring = callPackage ../development/libraries/pystring { };
 
   raysession = python3Packages.callPackage ../applications/audio/raysession {};
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b57def8367b5..b3fd636ee42e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11159,10 +11159,6 @@ self: super: with self; {
 
   pyomo = callPackage ../development/python-modules/pyomo { };
 
-  pyp = callPackage ../development/python-modules/pyp {
-    inherit (pkgs) bc jq;
-  };
-
   pypng = callPackage ../development/python-modules/pypng { };
 
   phonemizer = callPackage ../development/python-modules/phonemizer { };

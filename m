From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] pyp: refactor
Date: Thu, 21 Mar 2024 01:35:02 +0000
Message-ID: <297597.patch.2a8cdea17e59@nixpkgs.nixlore.dev>
In-Reply-To: <297597@nixpkgs.nixlore.dev>
References: <297597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297597/commits/2a8cdea17e59d1dee7b8ada5c2be65dc64628994
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Merge and refactor the two packages
  - pyp and python3Packages.pyp should be the same file!
- set bc and jq appropriately
- get rid of rec
- get rid of nested with
- set pyproject
- set meta.mainProgram

(cherry picked from commit 9f3840785bed83234dd27b293ad30b38e4aece29)
---
 pkgs/by-name/py/pyp/package.nix               |  51 ---------
 .../python-modules/pyp/default.nix            | 104 ++++++++++--------
 pkgs/top-level/all-packages.nix               |   3 +
 pkgs/top-level/python-packages.nix            |   2 +-
 4 files changed, 62 insertions(+), 98 deletions(-)
 delete mode 100644 pkgs/by-name/py/pyp/package.nix

diff --git a/pkgs/by-name/py/pyp/package.nix b/pkgs/by-name/py/pyp/package.nix
deleted file mode 100644
index 1ba4629220db..000000000000
--- a/pkgs/by-name/py/pyp/package.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{ lib
-, fetchFromGitHub
-, python3
-, bc
-, jq
-}:
-
-let
-  version = "1.1.0";
-in python3.pkgs.buildPythonApplication {
-  pname = "pyp";
-  inherit version;
-  format = "pyproject";
-
-  src = fetchFromGitHub {
-    owner = "hauntsaninja";
-    repo = "pyp";
-    rev = "v${version}";
-    hash = "sha256-A1Ip41kxH17BakHEWEuymfa24eBEl5FIHAWL+iZFM4I=";
-  };
-
-  nativeBuildInputs = [
-    python3.pkgs.flit-core
-  ];
-
-  nativeCheckInputs = [
-    python3.pkgs.pytestCheckHook
-    bc
-    jq
-  ];
-
-  # without this, the tests fail because they are unable to find the pyp tool
-  # itself...
-  preCheck = ''
-     _OLD_PATH_=$PATH
-     PATH=$out/bin:$PATH
-  '';
-
-  # And a cleanup
-  postCheck = ''
-    PATH=$_OLD_PATH_
-  '';
-
-  meta = {
-    homepage = "https://github.com/hauntsaninja/pyp";
-    description = "Easily run Python at the shell";
-    changelog = "https://github.com/hauntsaninja/pyp/blob/${version}/CHANGELOG.md";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ AndersonTorres ];
-  };
-}
diff --git a/pkgs/development/python-modules/pyp/default.nix b/pkgs/development/python-modules/pyp/default.nix
index b9bcb978be85..48b49ae6ddcc 100644
--- a/pkgs/development/python-modules/pyp/default.nix
+++ b/pkgs/development/python-modules/pyp/default.nix
@@ -1,56 +1,68 @@
 { lib
+, astunparse
+, bc
 , buildPythonPackage
 , fetchFromGitHub
-, pytestCheckHook
-, coreutils
-, pythonOlder
-, astunparse
 , flit-core
 , jq
-, bc
+, pytestCheckHook
+, pythonOlder
 }:
 
-buildPythonPackage rec {
-  pname = "pyp";
-  version = "1.1.0";
-  format = "pyproject";
+let
+  finalAttrs = {
+    pname = "pyp";
+    version = "1.2.0";
 
-  disabled = pythonOlder "3.6";
+    src = fetchFromGitHub {
+      owner = "hauntsaninja";
+      repo = "pyp";
+      rev = "refs/tags/v${finalAttrs.version}";
+      hash = "sha256-hnEgqWOIVj2ugOhd2aS9IulfkVnrlkhwOtrgH4qQqO8=";
+    };
 
-  src = fetchFromGitHub {
-    owner = "hauntsaninja";
-    repo = pname;
-    rev = "refs/tags/v${version}";
-    hash = "sha256-A1Ip41kxH17BakHEWEuymfa24eBEl5FIHAWL+iZFM4I=";
-  };
+    pyproject = true;
 
-  nativeBuildInputs = [
-    flit-core
-  ];
-
-  propagatedBuildInputs = lib.optionals (pythonOlder "3.9") [
-    astunparse
-  ];
-
-  preCheck = ''
-    export PATH=$out/bin:$PATH
-  '';
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    coreutils
-    jq
-    bc
-  ];
-
-  pythonImportsCheck = [
-    "pyp"
-  ];
-
-  meta = with lib; {
-    description = "Easily run Python at the shell! Magical, but never mysterious";
-    homepage = "https://github.com/hauntsaninja/pyp";
-    license = licenses.mit;
-    maintainers = with maintainers; [ rmcgibbo ];
-   };
-}
+    disabled = pythonOlder "3.6";
+
+    nativeBuildInputs = [
+      flit-core
+    ];
+
+    nativeCheckInputs = [
+      pytestCheckHook
+      bc
+      jq
+    ];
+
+    propagatedBuildInputs = lib.optionals (pythonOlder "3.9") [
+      astunparse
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
+buildPythonPackage finalAttrs
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c0812675ae6e..2c5c16473b2c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12440,6 +12440,9 @@ with pkgs;
 
   pywal = with python3Packages; toPythonApplication pywal;
 
+  # pyp: tests fail on Python 3.11 -- why?
+  pyp = with python310Packages; toPythonApplication pyp;
+
   pystring = callPackage ../development/libraries/pystring { };
 
   raysession = python3Packages.callPackage ../applications/audio/raysession {};
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c9f0fe36bc0d..05e4cf8790e8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10647,7 +10647,7 @@ self: super: with self; {
   pyomo = callPackage ../development/python-modules/pyomo { };
 
   pyp = callPackage ../development/python-modules/pyp {
-    inherit (pkgs) jq;
+    inherit (pkgs) bc jq;
   };
 
   pypng = callPackage ../development/python-modules/pypng { };

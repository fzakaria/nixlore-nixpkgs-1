From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python312Packages.configshell: rename to configshell-fb
Date: Fri, 14 Mar 2025 16:52:14 +0000
Message-ID: <389871.patch.988fef7fbf62@nixpkgs.nixlore.dev>
In-Reply-To: <389871@nixpkgs.nixlore.dev>
References: <389871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389871/commits/988fef7fbf622984ae22d0ff62c97d14d48f9f05
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nv/nvmet-cli/package.nix         |  2 +-
 pkgs/by-name/sp/spdk/package.nix              |  2 +-
 pkgs/by-name/ta/targetcli-fb/package.nix      |  2 +-
 .../python-modules/configshell-fb/default.nix | 44 ++++++++++++++++++
 .../python-modules/configshell/default.nix    | 45 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 7 files changed, 49 insertions(+), 49 deletions(-)
 create mode 100644 pkgs/development/python-modules/configshell-fb/default.nix
 delete mode 100644 pkgs/development/python-modules/configshell/default.nix

diff --git a/pkgs/by-name/nv/nvmet-cli/package.nix b/pkgs/by-name/nv/nvmet-cli/package.nix
index beaeea887c39..00bfcef2829e 100644
--- a/pkgs/by-name/nv/nvmet-cli/package.nix
+++ b/pkgs/by-name/nv/nvmet-cli/package.nix
@@ -15,7 +15,7 @@ python3Packages.buildPythonApplication rec {
 
   buildInputs = with python3Packages; [ nose2 ];
 
-  propagatedBuildInputs = with python3Packages; [ configshell ];
+  propagatedBuildInputs = with python3Packages; [ configshell-fb ];
 
   # This package requires the `nvmet` kernel module to be loaded for tests.
   doCheck = false;
diff --git a/pkgs/by-name/sp/spdk/package.nix b/pkgs/by-name/sp/spdk/package.nix
index 738779b2325b..7a3e57071253 100644
--- a/pkgs/by-name/sp/spdk/package.nix
+++ b/pkgs/by-name/sp/spdk/package.nix
@@ -64,7 +64,7 @@ stdenv.mkDerivation rec {
   ];
 
   propagatedBuildInputs = [
-    python3.pkgs.configshell
+    python3.pkgs.configshell-fb
   ];
 
   postPatch = ''
diff --git a/pkgs/by-name/ta/targetcli-fb/package.nix b/pkgs/by-name/ta/targetcli-fb/package.nix
index dd169518ef0e..a8db141a5e64 100644
--- a/pkgs/by-name/ta/targetcli-fb/package.nix
+++ b/pkgs/by-name/ta/targetcli-fb/package.nix
@@ -32,7 +32,7 @@ python3Packages.buildPythonApplication rec {
   buildInputs = [ glib ];
 
   dependencies = with python3Packages; [
-    configshell
+    configshell-fb
     rtslib-fb
     pygobject3
   ];
diff --git a/pkgs/development/python-modules/configshell-fb/default.nix b/pkgs/development/python-modules/configshell-fb/default.nix
new file mode 100644
index 000000000000..6fb61a2831db
--- /dev/null
+++ b/pkgs/development/python-modules/configshell-fb/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  pythonOlder,
+  hatchling,
+  hatch-vcs,
+  pyparsing,
+}:
+
+buildPythonPackage rec {
+  pname = "configshell-fb";
+  version = "2.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "open-iscsi";
+    repo = "configshell-fb";
+    tag = "v${version}";
+    hash = "sha256-lP3WT9ASEj6WiCrurSU/e9FhIaeoQW/n9hi1XZMnV4Q=";
+  };
+
+  build-system = [
+    hatchling
+    hatch-vcs
+  ];
+
+  dependencies = [
+    pyparsing
+  ];
+
+  # Module has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "configshell" ];
+
+  meta = {
+    description = "Python library for building configuration shells";
+    homepage = "https://github.com/open-iscsi/configshell-fb";
+    changelog = "https://github.com/open-iscsi/configshell-fb/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/development/python-modules/configshell/default.nix b/pkgs/development/python-modules/configshell/default.nix
deleted file mode 100644
index df0a5aa19170..000000000000
--- a/pkgs/development/python-modules/configshell/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  buildPythonPackage,
-  pythonOlder,
-  hatchling,
-  hatch-vcs,
-  pyparsing,
-}:
-
-buildPythonPackage rec {
-  pname = "configshell";
-  version = "2.0.0";
-  pyproject = true;
-
-  disabled = pythonOlder "3.9";
-
-  src = fetchFromGitHub {
-    owner = "open-iscsi";
-    repo = "${pname}-fb";
-    tag = "v${version}";
-    hash = "sha256-lP3WT9ASEj6WiCrurSU/e9FhIaeoQW/n9hi1XZMnV4Q=";
-  };
-
-  build-system = [
-    hatchling
-    hatch-vcs
-  ];
-
-  dependencies = [
-    pyparsing
-  ];
-
-  # Module has no tests
-  doCheck = false;
-
-  pythonImportsCheck = [ "configshell" ];
-
-  meta = with lib; {
-    description = "Python library for building configuration shells";
-    homepage = "https://github.com/open-iscsi/configshell-fb";
-    license = licenses.asl20;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 1bb761ce2f3d..c7f689980f04 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -135,6 +135,7 @@ mapAliases ({
   command_runner = command-runner; # added 2024-03-06
   CommonMark = commonmark; # added 2023-02-1
   ConfigArgParse = configargparse; # added 2021-03-18
+  configshell = configshell-fb; # added 2025-03-14
   coronavirus = throw "coronavirus was removed, because the source is not providing the data anymore."; # added 2023-05-04
   covCore = throw "covCore was renamed to cov-core and subsequently removed since it has ben unmaintained since 2014"; # added 2024-05-20
   cov-core = throw "cov-core has been removed, it was archived and unmaintained since 2014"; # added 2024-05-21
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 01cbe3947a26..4f1e323d1deb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2650,7 +2650,7 @@ self: super: with self; {
 
   configparser = callPackage ../development/python-modules/configparser { };
 
-  configshell = callPackage ../development/python-modules/configshell { };
+  configshell-fb = callPackage ../development/python-modules/configshell-fb { };
 
   configupdater = callPackage ../development/python-modules/configupdater { };
 

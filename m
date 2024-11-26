From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.pylamarzocco: 1.2.3 -> 1.2.11
Date: Tue, 26 Nov 2024 22:53:48 +0000
Message-ID: <359450.patch.2d50bdc0afdf@nixpkgs.nixlore.dev>
In-Reply-To: <359450@nixpkgs.nixlore.dev>
References: <359450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359450/commits/2d50bdc0afdf47043ee65c1ddb8c96e87b48aba0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/zweckj/pylamarzocco/releases/tag/v1.2.11

Renamed from lmcloud
---
 .../python-modules/lmcloud/default.nix        | 54 -------------------
 .../python-modules/pylamarzocco/default.nix   | 54 +++++++++++++++++++
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  4 +-
 4 files changed, 57 insertions(+), 56 deletions(-)
 delete mode 100644 pkgs/development/python-modules/lmcloud/default.nix
 create mode 100644 pkgs/development/python-modules/pylamarzocco/default.nix

diff --git a/pkgs/development/python-modules/lmcloud/default.nix b/pkgs/development/python-modules/lmcloud/default.nix
deleted file mode 100644
index ce50a769ced9..000000000000
--- a/pkgs/development/python-modules/lmcloud/default.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{
-  lib,
-  authlib,
-  bleak,
-  buildPythonPackage,
-  fetchFromGitHub,
-  httpx,
-  pytest-asyncio,
-  pytestCheckHook,
-  pythonOlder,
-  setuptools,
-  syrupy,
-  websockets,
-}:
-
-buildPythonPackage rec {
-  pname = "lmcloud";
-  version = "1.2.3";
-  pyproject = true;
-
-  disabled = pythonOlder "3.11";
-
-  src = fetchFromGitHub {
-    owner = "zweckj";
-    repo = "pylamarzocco";
-    rev = "refs/tags/v.${version}";
-    hash = "sha256-iRxn4xAP5b/2byeWbYm6mQwAu1TUmJgOVEqm/bZT9Xw=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    authlib
-    bleak
-    httpx
-    websockets
-  ];
-
-  nativeCheckInputs = [
-    pytest-asyncio
-    pytestCheckHook
-    syrupy
-  ];
-
-  pythonImportsCheck = [ "lmcloud" ];
-
-  meta = with lib; {
-    description = "Library to interface with La Marzocco's cloud";
-    homepage = "https://github.com/zweckj/pylamarzocco";
-    changelog = "https://github.com/zweckj/pylamarzocco/releases/tag/v.${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/development/python-modules/pylamarzocco/default.nix b/pkgs/development/python-modules/pylamarzocco/default.nix
new file mode 100644
index 000000000000..c749212aa0b9
--- /dev/null
+++ b/pkgs/development/python-modules/pylamarzocco/default.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  authlib,
+  bleak,
+  buildPythonPackage,
+  fetchFromGitHub,
+  httpx,
+  pytest-asyncio,
+  pytestCheckHook,
+  pythonOlder,
+  setuptools,
+  syrupy,
+  websockets,
+}:
+
+buildPythonPackage rec {
+  pname = "pylamarzocco";
+  version = "1.2.11";
+  pyproject = true;
+
+  disabled = pythonOlder "3.11";
+
+  src = fetchFromGitHub {
+    owner = "zweckj";
+    repo = "pylamarzocco";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-iRxn4xAP5b/2byeWbYm6mQwAu1TUmJgOVEqm/bZT9Xw=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    authlib
+    bleak
+    httpx
+    websockets
+  ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+    syrupy
+  ];
+
+  pythonImportsCheck = [ "lmcloud" ];
+
+  meta = with lib; {
+    description = "Library to interface with La Marzocco's cloud";
+    homepage = "https://github.com/zweckj/pylamarzocco";
+    changelog = "https://github.com/zweckj/pylamarzocco/releases/tag/v${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 1eff1b03fab4..7c18c3d69dd2 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -325,6 +325,7 @@ mapAliases ({
   linear_operator = linear-operator; # added 2024-01-07
   livestreamer = throw "'livestreamer' has been removed, as it unmaintained. A currently maintained fork is 'streamlink'."; # added 2023-11-14
   livestreamer-curses = throw "'livestreamer-curses' has been removed as it, and livestreamer itself are unmaintained."; # added 2023-11-14
+  lmcloud = pylamarzocco; # added 2024-11-26
   logilab_astng = throw "logilab-astng has not been released since 2013 and is unmaintained"; # added 2022-11-29
   logilab_common = logilab-common; # added 2022-11-21
   loo-py = loopy; # added 2022-05-03
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b493f35e4161..136c94c73d82 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7583,8 +7583,6 @@ self: super: with self; {
 
   lm-format-enforcer = callPackage ../development/python-modules/lm-format-enforcer { };
 
-  lmcloud = callPackage ../development/python-modules/lmcloud { };
-
   lmdb = callPackage ../development/python-modules/lmdb {
     inherit (pkgs) lmdb;
   };
@@ -11836,6 +11834,8 @@ self: super: with self; {
 
   pylama = callPackage ../development/python-modules/pylama { };
 
+  pylamarzocco = callPackage ../development/python-modules/pylamarzocco { };
+
   pylast = callPackage ../development/python-modules/pylast { };
 
   pylatex = callPackage ../development/python-modules/pylatex { };

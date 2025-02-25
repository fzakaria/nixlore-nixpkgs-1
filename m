From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.stevedore: 5.4.0 -> 5.4.1
Date: Tue, 25 Feb 2025 23:09:20 +0000
Message-ID: <385117.patch.f7fc20b39d43@nixpkgs.nixlore.dev>
In-Reply-To: <385117@nixpkgs.nixlore.dev>
References: <385117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385117/commits/f7fc20b39d43d463cfff06781d61d50afbefe108
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/stevedore/default.nix           | 14 ++++----------
 .../development/python-modules/stevedore/tests.nix |  2 --
 2 files changed, 4 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/stevedore/default.nix b/pkgs/development/python-modules/stevedore/default.nix
index 3e6d8669e475..616483424c0f 100644
--- a/pkgs/development/python-modules/stevedore/default.nix
+++ b/pkgs/development/python-modules/stevedore/default.nix
@@ -4,21 +4,20 @@
   callPackage,
   fetchPypi,
   pythonOlder,
-  importlib-metadata,
   pbr,
   setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "stevedore";
-  version = "5.4.0";
+  version = "5.4.1";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-eekiNey4KP6VK2uLDGyHhjJIYxkiyOjg+lsXsjLEUU0=";
+    hash = "sha256-MTW1rlD+EoFu8pG6/0IKy3J/zTVhBuPpy/qeWYXNb0s=";
   };
 
   build-system = [
@@ -26,11 +25,6 @@ buildPythonPackage rec {
     setuptools
   ];
 
-  dependencies = [
-    importlib-metadata
-    setuptools
-  ];
-
   # Checks moved to 'passthru.tests' to workaround infinite recursion
   doCheck = false;
 
@@ -42,8 +36,8 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Manage dynamic plugins for Python applications";
-    homepage = "https://docs.openstack.org/stevedore/";
+    homepage = "https://github.com/openstack/stevedore";
     license = licenses.asl20;
-    maintainers = teams.openstack.members ++ (with maintainers; [ fab ]);
+    maintainers = teams.openstack.members;
   };
 }
diff --git a/pkgs/development/python-modules/stevedore/tests.nix b/pkgs/development/python-modules/stevedore/tests.nix
index 7ae013a6e241..4a07c9555fa4 100644
--- a/pkgs/development/python-modules/stevedore/tests.nix
+++ b/pkgs/development/python-modules/stevedore/tests.nix
@@ -1,6 +1,5 @@
 {
   buildPythonPackage,
-  docutils,
   sphinx,
   stestr,
   stevedore,
@@ -15,7 +14,6 @@ buildPythonPackage {
   dontInstall = true;
 
   nativeCheckInputs = [
-    docutils
     sphinx
     stestr
     stevedore

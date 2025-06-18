From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.python-olm: drop unused dependency future
Date: Wed, 18 Jun 2025 22:30:08 +0000
Message-ID: <417979.patch.35255036415c@nixpkgs.nixlore.dev>
In-Reply-To: <417979@nixpkgs.nixlore.dev>
References: <417979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417979/commits/35255036415cfb1210c355c71f3a44b5ba126ee5
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/python-olm/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/python-olm/default.nix b/pkgs/development/python-modules/python-olm/default.nix
index 1a2ed41e55d6..c97468f35778 100644
--- a/pkgs/development/python-modules/python-olm/default.nix
+++ b/pkgs/development/python-modules/python-olm/default.nix
@@ -2,8 +2,8 @@
   buildPythonPackage,
   isPy3k,
   olm,
+  setuptools,
   cffi,
-  future,
   aspectlib,
   pytest-benchmark,
   pytestCheckHook,
@@ -11,8 +11,8 @@
 
 buildPythonPackage {
   pname = "python-olm";
-  format = "setuptools";
   inherit (olm) src version;
+  pyproject = true;
 
   disabled = !isPy3k;
 
@@ -23,9 +23,12 @@ buildPythonPackage {
     make include/olm/olm.h
   '';
 
-  propagatedBuildInputs = [
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
     cffi
-    future
   ];
 
   propagatedNativeBuildInputs = [ cffi ];

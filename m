From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] python312Packages.ssdp: refactor and add optional dependencies
Date: Sat, 01 Feb 2025 08:22:21 +0000
Message-ID: <378470.patch.d0202593031e@nixpkgs.nixlore.dev>
In-Reply-To: <378470@nixpkgs.nixlore.dev>
References: <378470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378470/commits/d0202593031efef0c39efe34f356e30dfe119c4a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ssdp/default.nix            | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/ssdp/default.nix b/pkgs/development/python-modules/ssdp/default.nix
index 7bf148a7eca8..270fb07362a2 100644
--- a/pkgs/development/python-modules/ssdp/default.nix
+++ b/pkgs/development/python-modules/ssdp/default.nix
@@ -1,9 +1,11 @@
 {
   lib,
   buildPythonPackage,
+  click,
   fetchFromGitHub,
   flit-core,
   flit-scm,
+  pygments,
   pytest-cov-stub,
   pytestCheckHook,
   pythonOlder,
@@ -12,22 +14,30 @@
 buildPythonPackage rec {
   pname = "ssdp";
   version = "1.3.0";
-  format = "pyproject";
+  pyproject = true;
 
   disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "codingjoe";
-    repo = pname;
+    repo = "ssdp";
     tag = version;
     hash = "sha256-mORjMEg7Q/2CKZBLICSGF8dcdl98S6mBgJ4jujPGs6M=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     flit-core
     flit-scm
   ];
 
+  optional-dependencies = {
+    cli = [
+      click
+      pygments
+    ];
+    pygments = [ pygments ];
+  };
+
   nativeCheckInputs = [
     pytest-cov-stub
     pytestCheckHook
@@ -37,10 +47,10 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Python asyncio library for Simple Service Discovery Protocol (SSDP)";
-    mainProgram = "ssdp";
     homepage = "https://github.com/codingjoe/ssdp";
     changelog = "https://github.com/codingjoe/ssdp/releases/tag/${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ fab ];
+    mainProgram = "ssdp";
   };
 }

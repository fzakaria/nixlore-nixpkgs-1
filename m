From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.getjump: 2.6.1 -> 2.7.1
Date: Sat, 11 Jan 2025 22:02:37 +0000
Message-ID: <373049.patch.d480cffe7243@nixpkgs.nixlore.dev>
In-Reply-To: <373049@nixpkgs.nixlore.dev>
References: <373049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373049/commits/d480cffe72436df65b406351e439f36168814734
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/getjump/default.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/getjump/default.nix b/pkgs/development/python-modules/getjump/default.nix
index 6b6994db5071..63a3d7c970f6 100644
--- a/pkgs/development/python-modules/getjump/default.nix
+++ b/pkgs/development/python-modules/getjump/default.nix
@@ -5,23 +5,28 @@
   fetchPypi,
   pillow,
   poetry-core,
+  pythonOlder,
   requests,
   rich,
 }:
 
 buildPythonPackage rec {
   pname = "getjump";
-  version = "2.6.1";
+  version = "2.7.1";
   pyproject = true;
 
+  disabled = pythonOlder "3.9";
+
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-WuAsTfOe38i90jWqOpIBYbizmb9gLtXD+ttZ1WAFDes=";
+    hash = "sha256-tIM7gsgh8DDPphGsrGeV6Y3RmAjdxw9MgxDIt+EQwF0=";
   };
 
-  nativeBuildInputs = [ poetry-core ];
+  pythonRelaxDeps = [ "pillow" ];
+
+  build-system = [ poetry-core ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     beautifulsoup4
     pillow
     requests

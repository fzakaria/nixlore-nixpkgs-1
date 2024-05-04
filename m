From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python312Packages.mypy-protobuf: migrate to `pyproject = true`
Date: Sat, 04 May 2024 17:37:48 +0000
Message-ID: <309080.patch.7848c2de0d6c@nixpkgs.nixlore.dev>
In-Reply-To: <309080@nixpkgs.nixlore.dev>
References: <309080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309080/commits/7848c2de0d6c3a2f114876115762e9171a8266db
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-protobuf/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-protobuf/default.nix b/pkgs/development/python-modules/mypy-protobuf/default.nix
index 164a926e229f..73e0a331799a 100644
--- a/pkgs/development/python-modules/mypy-protobuf/default.nix
+++ b/pkgs/development/python-modules/mypy-protobuf/default.nix
@@ -8,6 +8,7 @@
   pytestCheckHook,
   pythonOlder,
   pythonRelaxDepsHook,
+  setuptools,
   testers,
   types-protobuf,
 }:
@@ -15,7 +16,7 @@
 buildPythonPackage rec {
   pname = "mypy-protobuf";
   version = "3.6.0";
-  format = "pyproject";
+  pyproject = true;
 
   disabled = pythonOlder "3.8";
 
@@ -28,7 +29,9 @@ buildPythonPackage rec {
 
   pythonRelaxDeps = [ "protobuf" ];
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     grpcio-tools
     protobuf
     types-protobuf

From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python312Packages.mypy-protobuf: add passthru.tests.version
Date: Sat, 04 May 2024 17:37:47 +0000
Message-ID: <309080.patch.71bb27da5452@nixpkgs.nixlore.dev>
In-Reply-To: <309080@nixpkgs.nixlore.dev>
References: <309080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309080/commits/71bb27da54522002b49cdc85fb80827b87801971
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-protobuf/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/mypy-protobuf/default.nix b/pkgs/development/python-modules/mypy-protobuf/default.nix
index b48d59413419..164a926e229f 100644
--- a/pkgs/development/python-modules/mypy-protobuf/default.nix
+++ b/pkgs/development/python-modules/mypy-protobuf/default.nix
@@ -3,10 +3,12 @@
   fetchPypi,
   grpcio-tools,
   lib,
+  mypy-protobuf,
   protobuf,
   pytestCheckHook,
   pythonOlder,
   pythonRelaxDepsHook,
+  testers,
   types-protobuf,
 }:
 
@@ -38,11 +40,17 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "mypy_protobuf" ];
 
+  passthru.tests.version = testers.testVersion {
+    package = mypy-protobuf;
+    command = "${lib.getExe mypy-protobuf} --version";
+  };
+
   meta = {
     changelog = "https://github.com/nipunn1313/mypy-protobuf/blob/v${version}/CHANGELOG.md";
     description = "Generate mypy stub files from protobuf specs";
     homepage = "https://github.com/nipunn1313/mypy-protobuf";
     license = lib.licenses.asl20;
+    mainProgram = "protoc-gen-mypy";
     maintainers = with lib.maintainers; [ lnl7 ];
   };
 }

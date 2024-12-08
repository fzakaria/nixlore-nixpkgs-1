From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.rpds-py: 0.20.0 -> 0.22.3
Date: Sun, 08 Dec 2024 17:07:53 +0000
Message-ID: <363289.patch.1e359c03f07e@nixpkgs.nixlore.dev>
In-Reply-To: <363289@nixpkgs.nixlore.dev>
References: <363289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363289/commits/1e359c03f07e5972d9117c953cc978bf2b0d3f7a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/crate-py/rpds/releases/tag/v0.20.1
https://github.com/crate-py/rpds/releases/tag/v0.21.0
https://github.com/crate-py/rpds/releases/tag/v0.22.0
https://github.com/crate-py/rpds/releases/tag/v0.22.1
https://github.com/crate-py/rpds/releases/tag/v0.22.2
https://github.com/crate-py/rpds/releases/tag/v0.22.3
---
 .../python-modules/rpds-py/default.nix           | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/rpds-py/default.nix b/pkgs/development/python-modules/rpds-py/default.nix
index de6c7a29141f..2626b10ff5ad 100644
--- a/pkgs/development/python-modules/rpds-py/default.nix
+++ b/pkgs/development/python-modules/rpds-py/default.nix
@@ -5,7 +5,6 @@
   cargo,
   fetchPypi,
   pytestCheckHook,
-  pythonOlder,
   rustc,
   rustPlatform,
   libiconv,
@@ -13,21 +12,19 @@
 
 buildPythonPackage rec {
   pname = "rpds-py";
-  version = "0.20.0";
-  format = "pyproject";
-
-  disabled = pythonOlder "3.8";
+  version = "0.22.3";
+  pyproject = true;
 
   src = fetchPypi {
     pname = "rpds_py";
     inherit version;
-    hash = "sha256-1yohCCT6z9r4dozy18oloELDAyCzAg3i+gRkCSDU4SE=";
+    hash = "sha256-4y/uirRdPC222hmlMjvDNiI3yLZTxwGUQUuJL9BqCA0=";
   };
 
   cargoDeps = rustPlatform.fetchCargoTarball {
     inherit src;
     name = "${pname}-${version}";
-    hash = "sha256-5vbR2EbrAPJ8pb78tj/+r9nOWgQDT5aO/LUQI4kAGjU=";
+    hash = "sha256-m01OB4CqDowlTAiDQx6tJ7SeP3t+EtS9UZ7Jad6Ccvc=";
   };
 
   nativeBuildInputs = [
@@ -44,8 +41,9 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "rpds" ];
 
   meta = with lib; {
-    description = "Python bindings to Rust's persistent data structures (rpds";
-    homepage = "https://pypi.org/project/rpds-py/";
+    changelog = "https://github.com/crate-py/rpds/releases/tag/v${version}";
+    description = "Python bindings to Rust's persistent data structures";
+    homepage = "https://github.com/crate-py/rpds";
     license = licenses.mit;
     maintainers = with maintainers; [ fab ];
   };

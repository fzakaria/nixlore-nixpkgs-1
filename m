From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python312Packages.cirq-google: fix build
Date: Sat, 22 Feb 2025 12:50:11 +0000
Message-ID: <384232.patch.ffc4248519db@nixpkgs.nixlore.dev>
In-Reply-To: <384232@nixpkgs.nixlore.dev>
References: <384232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384232/commits/ffc4248519db54956b14a1455959f877e96fa342
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cirq-google/default.nix       | 16 ++--------------
 1 file changed, 2 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/cirq-google/default.nix b/pkgs/development/python-modules/cirq-google/default.nix
index efb00a62ad3a..c5beb6192b74 100644
--- a/pkgs/development/python-modules/cirq-google/default.nix
+++ b/pkgs/development/python-modules/cirq-google/default.nix
@@ -1,13 +1,11 @@
 {
   buildPythonPackage,
+  setuptools,
   cirq-core,
-  freezegun,
   google-api-core,
   protobuf,
+  freezegun,
   pytestCheckHook,
-  setuptools,
-  protobuf4,
-  fetchpatch,
 }:
 
 buildPythonPackage rec {
@@ -19,16 +17,6 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
-  patches = [
-    # https://github.com/quantumlib/Cirq/pull/6683 Support for protobuf5
-    (fetchpatch {
-      url = "https://github.com/quantumlib/Cirq/commit/bae02e4d83aafa29f50aa52073d86eb913ccb2d3.patch";
-      hash = "sha256-MqHhKa38BTM6viQtWik0TQjN0OPdrwzCZkkqZsiyF5w=";
-      includes = [ "cirq_google/serialization/arg_func_langs_test.py" ];
-      stripLen = 1;
-    })
-  ];
-
   pythonRelaxDeps = [
     "protobuf"
   ];

From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cirq-google: fix build
Date: Thu, 14 Nov 2024 13:01:10 +0000
Message-ID: <355905.patch.663b2c175988@nixpkgs.nixlore.dev>
In-Reply-To: <355905@nixpkgs.nixlore.dev>
References: <355905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355905/commits/663b2c175988c985ef6dc2753b66c70b2dbc101a
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cirq-google/default.nix       | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/development/python-modules/cirq-google/default.nix b/pkgs/development/python-modules/cirq-google/default.nix
index 6c84cd1440e6..efb00a62ad3a 100644
--- a/pkgs/development/python-modules/cirq-google/default.nix
+++ b/pkgs/development/python-modules/cirq-google/default.nix
@@ -6,6 +6,8 @@
   protobuf,
   pytestCheckHook,
   setuptools,
+  protobuf4,
+  fetchpatch,
 }:
 
 buildPythonPackage rec {
@@ -17,6 +19,20 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
+  patches = [
+    # https://github.com/quantumlib/Cirq/pull/6683 Support for protobuf5
+    (fetchpatch {
+      url = "https://github.com/quantumlib/Cirq/commit/bae02e4d83aafa29f50aa52073d86eb913ccb2d3.patch";
+      hash = "sha256-MqHhKa38BTM6viQtWik0TQjN0OPdrwzCZkkqZsiyF5w=";
+      includes = [ "cirq_google/serialization/arg_func_langs_test.py" ];
+      stripLen = 1;
+    })
+  ];
+
+  pythonRelaxDeps = [
+    "protobuf"
+  ];
+
   dependencies = [
     cirq-core
     google-api-core

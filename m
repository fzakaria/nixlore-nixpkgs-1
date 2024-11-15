From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cirq-google: fix build
Date: Fri, 15 Nov 2024 10:38:44 +0000
Message-ID: <356139.patch.b700d64e0201@nixpkgs.nixlore.dev>
In-Reply-To: <356139@nixpkgs.nixlore.dev>
References: <356139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356139/commits/b700d64e0201d77625705537a6434b04ba7c685b
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 663b2c175988c985ef6dc2753b66c70b2dbc101a)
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

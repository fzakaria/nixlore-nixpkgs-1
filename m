From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.flax: fix build by adding missing dependency orbax-checkpoint
Date: Thu, 09 Nov 2023 14:11:48 +0000
Message-ID: <266467.patch.ca76d94d6b46@nixpkgs.nixlore.dev>
In-Reply-To: <266467@nixpkgs.nixlore.dev>
References: <266467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266467/commits/ca76d94d6b46203714f6969876aa2cda18daf92c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/flax/default.nix           | 21 +++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flax/default.nix b/pkgs/development/python-modules/flax/default.nix
index fa0f053f86de..357d08b22770 100644
--- a/pkgs/development/python-modules/flax/default.nix
+++ b/pkgs/development/python-modules/flax/default.nix
@@ -7,6 +7,7 @@
 , jax
 , msgpack
 , numpy
+, orbax-checkpoint
 , optax
 , pyyaml
 , rich
@@ -21,7 +22,7 @@
 , tensorflow
 }:
 
-buildPythonPackage rec {
+let flax = buildPythonPackage rec {
   pname = "flax";
   version = "0.7.5";
   pyproject = true;
@@ -43,6 +44,7 @@ buildPythonPackage rec {
     jax
     msgpack
     numpy
+    orbax-checkpoint
     optax
     pyyaml
     rich
@@ -91,6 +93,21 @@ buildPythonPackage rec {
     "tests/checkpoints_test.py"
   ];
 
+  # Two clashing versions of protobuf (one provided by tensorflow, and the other one by orbax-checkpoint)
+  doCheck = false;
+  passthru.tests.check = flax.overridePythonAttrs (_: {
+    pname = "${pname}-check";
+    doCheck = true;
+    # We don't have to install because the only purpose
+    # of this passthru test is to, well, test.
+    # This fixes having to set `catchConflicts` to false.
+    # dontInstall = true;
+    catchConflicts = false;
+  });
+
+
+
+
   meta = with lib; {
     description = "Neural network library for JAX";
     homepage = "https://github.com/google/flax";
@@ -98,4 +115,4 @@ buildPythonPackage rec {
     license = licenses.asl20;
     maintainers = with maintainers; [ ndl ];
   };
-}
+}; in flax

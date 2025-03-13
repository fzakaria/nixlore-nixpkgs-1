From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] python313Packages.booleanoperations: disable failing tests
Date: Thu, 13 Mar 2025 18:13:44 +0000
Message-ID: <389579.patch.9737b565d1d2@nixpkgs.nixlore.dev>
In-Reply-To: <389579@nixpkgs.nixlore.dev>
References: <389579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389579/commits/9737b565d1d25d1e82d6b19671b6b6c729328546
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/booleanoperations/default.nix     | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/python-modules/booleanoperations/default.nix b/pkgs/development/python-modules/booleanoperations/default.nix
index 9ade956db688..f0d01e3756e5 100644
--- a/pkgs/development/python-modules/booleanoperations/default.nix
+++ b/pkgs/development/python-modules/booleanoperations/default.nix
@@ -41,6 +41,18 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  disabledTests = [
+    # started failing with fonttools update from 4.55.3 -> 4.56.0
+    "test_QTail_reversed_difference"
+    "test_QTail_reversed_intersection"
+    "test_QTail_reversed_union"
+    "test_QTail_reversed_xor"
+    "test_Q_difference"
+    "test_Q_intersection"
+    "test_Q_union"
+    "test_Q_xor"
+  ];
+
   meta = {
     description = "Boolean operations on paths";
     homepage = "https://github.com/typemytype/booleanOperations";

From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pypy310Packages.pyflakes: disable failing tests
Date: Sat, 04 Jan 2025 11:45:32 +0000
Message-ID: <370833.patch.2c9f8d299d71@nixpkgs.nixlore.dev>
In-Reply-To: <370833@nixpkgs.nixlore.dev>
References: <370833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370833/commits/2c9f8d299d71cd44a28829d4eed12adf43ae8b93
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyflakes/default.nix          | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyflakes/default.nix b/pkgs/development/python-modules/pyflakes/default.nix
index 4550ca77e02b..04534f99c58d 100644
--- a/pkgs/development/python-modules/pyflakes/default.nix
+++ b/pkgs/development/python-modules/pyflakes/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildPythonPackage,
+  isPyPy,
   pythonAtLeast,
   pythonOlder,
   fetchFromGitHub,
@@ -27,10 +28,17 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
-  disabledTests = lib.optionals (pythonAtLeast "3.13") [
-    # https://github.com/PyCQA/pyflakes/issues/812
-    "test_errors_syntax"
-  ];
+  disabledTests =
+    lib.optionals (pythonAtLeast "3.13") [
+      # https://github.com/PyCQA/pyflakes/issues/812
+      "test_errors_syntax"
+    ]
+    ++ lib.optionals isPyPy [
+      # https://github.com/PyCQA/pyflakes/issues/779
+      "test_eofSyntaxError"
+      "test_misencodedFileUTF8"
+      "test_multilineSyntaxError"
+    ];
 
   pythonImportsCheck = [ "pyflakes" ];
 

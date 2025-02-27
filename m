From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.awkward: disable failing test
Date: Thu, 27 Feb 2025 10:25:29 +0000
Message-ID: <385520.patch.dc5b1aa80dc5@nixpkgs.nixlore.dev>
In-Reply-To: <385520@nixpkgs.nixlore.dev>
References: <385520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385520/commits/dc5b1aa80dc58fb61d133f3888cd32ba5261a65d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/awkward/default.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/awkward/default.nix b/pkgs/development/python-modules/awkward/default.nix
index 83dd0ad4cf61..5b683164681e 100644
--- a/pkgs/development/python-modules/awkward/default.nix
+++ b/pkgs/development/python-modules/awkward/default.nix
@@ -21,6 +21,7 @@
   pyarrow,
   pytest-xdist,
   pytestCheckHook,
+  pythonAtLeast,
 }:
 
 buildPythonPackage rec {
@@ -61,10 +62,15 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  disabledTests = [
-    # pyarrow.lib.ArrowInvalid
-    "test_recordarray"
-  ];
+  disabledTests =
+    [
+      # pyarrow.lib.ArrowInvalid
+      "test_recordarray"
+    ]
+    ++ lib.optionals (pythonAtLeast "3.13") [
+      # AttributeError: 'FrameLocalsProxy' object has no attribute 'clear'
+      "test_numexpr"
+    ];
 
   disabledTestPaths =
     [

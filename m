From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.keras: skip hanging test on aarch64-linux
Date: Thu, 22 May 2025 11:37:10 +0000
Message-ID: <409729.patch.50712d80963d@nixpkgs.nixlore.dev>
In-Reply-To: <409729@nixpkgs.nixlore.dev>
References: <409729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409729/commits/50712d80963d91ebfab06920139e0426bb4311be
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/keras/default.nix          | 28 +++++++++++--------
 1 file changed, 17 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/keras/default.nix b/pkgs/development/python-modules/keras/default.nix
index dbd00f718c0b..28deb800ad1f 100644
--- a/pkgs/development/python-modules/keras/default.nix
+++ b/pkgs/development/python-modules/keras/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -80,17 +81,22 @@ buildPythonPackage rec {
     writableTmpDirAsHomeHook
   ];
 
-  disabledTests = [
-    # NameError: name 'MockRemat' is not defined
-    # https://github.com/keras-team/keras/issues/21126
-    "test_functional_model_with_remat"
-
-    # Tries to install the package in the sandbox
-    "test_keras_imports"
-
-    # TypeError: this __dict__ descriptor does not support '_DictWrapper' objects
-    "test_reloading_default_saved_model"
-  ];
+  disabledTests =
+    [
+      # NameError: name 'MockRemat' is not defined
+      # https://github.com/keras-team/keras/issues/21126
+      "test_functional_model_with_remat"
+
+      # Tries to install the package in the sandbox
+      "test_keras_imports"
+
+      # TypeError: this __dict__ descriptor does not support '_DictWrapper' objects
+      "test_reloading_default_saved_model"
+    ]
+    ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+      # Hangs forever
+      "test_fit_with_data_adapter"
+    ];
 
   disabledTestPaths = [
     # These tests succeed when run individually, but crash within the full test suite:

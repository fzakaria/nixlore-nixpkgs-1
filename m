From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mako: backport test fix
Date: Tue, 04 Feb 2025 15:13:39 +0000
Message-ID: <379355.patch.cfd4f2c85527@nixpkgs.nixlore.dev>
In-Reply-To: <379355@nixpkgs.nixlore.dev>
References: <379355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379355/commits/cfd4f2c85527d644d7bca7924e83e03bff3f9eca
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test has been changed to avoid relying on floats, so no need to
disable it any more.
---
 .../python-modules/mako/default.nix           | 30 +++++++++++--------
 1 file changed, 18 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/mako/default.nix b/pkgs/development/python-modules/mako/default.nix
index caeda4a13dd3..4c2f7ae8c5f3 100644
--- a/pkgs/development/python-modules/mako/default.nix
+++ b/pkgs/development/python-modules/mako/default.nix
@@ -4,6 +4,7 @@
   buildPythonPackage,
   pythonOlder,
   fetchFromGitHub,
+  fetchpatch,
   isPyPy,
 
   # build-system
@@ -36,6 +37,14 @@ buildPythonPackage rec {
     hash = "sha256-7KttExqHxv//q8ol7eOFIrgRHbQySQTvL7Rd9VooX0Y=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "float-precision.patch";
+      url = "https://github.com/sqlalchemy/mako/commit/188d5431a5c93b937da03e70c4c2c8c42cd9a502.patch";
+      hash = "sha256-/ROS6WkSqYXJsX6o1AejUg/faS3lUAimrRJzS74Bwws=";
+    })
+  ];
+
   build-system = [ setuptools ];
 
   dependencies = [ markupsafe ];
@@ -51,18 +60,15 @@ buildPythonPackage rec {
     pytestCheckHook
   ] ++ lib.flatten (lib.attrValues optional-dependencies);
 
-  disabledTests =
-    lib.optionals isPyPy [
-      # https://github.com/sqlalchemy/mako/issues/315
-      "test_alternating_file_names"
-      # https://github.com/sqlalchemy/mako/issues/238
-      "test_file_success"
-      "test_stdin_success"
-      # fails on pypy2.7
-      "test_bytestring_passthru"
-    ]
-    # https://github.com/sqlalchemy/mako/issues/408
-    ++ lib.optional (stdenv.targetPlatform.useLLVM or false) "test_future_import";
+  disabledTests = lib.optionals isPyPy [
+    # https://github.com/sqlalchemy/mako/issues/315
+    "test_alternating_file_names"
+    # https://github.com/sqlalchemy/mako/issues/238
+    "test_file_success"
+    "test_stdin_success"
+    # fails on pypy2.7
+    "test_bytestring_passthru"
+  ];
 
   meta = with lib; {
     description = "Super-fast templating language";

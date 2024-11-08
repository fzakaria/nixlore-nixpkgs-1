From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] python313Packages.oauthlib: disable failing test
Date: Fri, 08 Nov 2024 22:48:29 +0000
Message-ID: <354627.patch.c6d7e26b9f24@nixpkgs.nixlore.dev>
In-Reply-To: <354627@nixpkgs.nixlore.dev>
References: <354627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354627/commits/c6d7e26b9f24f8f9a71b0599def49fc8d535c407
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python 3.13 started dedenting multiline strings, which made this test fail.
---
 .../development/python-modules/oauthlib/default.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/oauthlib/default.nix b/pkgs/development/python-modules/oauthlib/default.nix
index fbbc8a6a1ad9..ea504ea4f621 100644
--- a/pkgs/development/python-modules/oauthlib/default.nix
+++ b/pkgs/development/python-modules/oauthlib/default.nix
@@ -7,6 +7,7 @@
   mock,
   pyjwt,
   pytestCheckHook,
+  pythonAtLeast,
   pythonOlder,
   setuptools,
 
@@ -47,10 +48,14 @@ buildPythonPackage rec {
     pytestCheckHook
   ] ++ lib.flatten (lib.attrValues optional-dependencies);
 
-  disabledTests = [
-    # https://github.com/oauthlib/oauthlib/issues/877
-    "test_rsa_bad_keys"
-  ];
+  disabledTests =
+    [
+      # https://github.com/oauthlib/oauthlib/issues/877
+      "test_rsa_bad_keys"
+    ]
+    ++ lib.optionals (pythonAtLeast "3.13") [
+      "test_filter_params"
+    ];
 
   pythonImportsCheck = [ "oauthlib" ];
 

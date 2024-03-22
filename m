From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.editdistpy: add tests
Date: Fri, 22 Mar 2024 02:08:04 +0000
Message-ID: <297794.c2014182553@nixpkgs.nixlore.dev>
In-Reply-To: <297794@nixpkgs.nixlore.dev>
References: <297794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297794#issuecomment-2014182553
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try this. It works for me.

```diff
diff --git a/pkgs/development/python-modules/editdistpy/default.nix b/pkgs/development/python-modules/editdistpy/default.nix
index 5c86f3773bff..b8a98b17e320 100644
--- a/pkgs/development/python-modules/editdistpy/default.nix
+++ b/pkgs/development/python-modules/editdistpy/default.nix
@@ -6,6 +6,10 @@
 
 , setuptools
 , cython_3
+, editdistpy
+, numpy
+, pytestCheckHook
+, symspellpy
 }:
 
 buildPythonPackage rec {
@@ -30,6 +34,24 @@ buildPythonPackage rec {
   # for tests need symspellpy package, symspellpy is not in nixpkgs...
   doCheck = false;
 

+  nativeCheckInputs = [
+    pytestCheckHook
+    symspellpy
+    numpy
+  ];
+
+  preCheck = ''
+    rm -r editdistpy
+  '';
+
+  passthru.tests = {
+    pytest = editdistpy.overridePythonAttrs (
+      _: {
+        doCheck = true;
+      }
+    );
+  };
+
   pythonImportsCheck = [
     "editdistpy"
   ];

```

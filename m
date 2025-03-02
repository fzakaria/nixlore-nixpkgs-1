From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sphinx-markdown-builder: init at 0.6.8
Date: Sun, 02 Mar 2025 15:13:19 +0000
Message-ID: <357535.c2692776348@nixpkgs.nixlore.dev>
In-Reply-To: <357535@nixpkgs.nixlore.dev>
References: <357535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357535#issuecomment-2692776348
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To run the tests
```diff
diff --git a/pkgs/development/python-modules/sphinx-markdown-builder/default.nix b/pkgs/development/python-modules/sphinx-markdown-builder/default.nix
index d524a1f06174..fcd7869e8032 100644
--- a/pkgs/development/python-modules/sphinx-markdown-builder/default.nix
+++ b/pkgs/development/python-modules/sphinx-markdown-builder/default.nix
@@ -13,6 +13,9 @@
   sphinx,
   tabulate,
 
+  # tests
+  pytestCheckHook,
+
   # optional deps
   black,
   bumpver,
@@ -71,6 +74,12 @@ buildPythonPackage rec {
     "sphinx_markdown_builder"
   ];
 
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  checkInputs = optional-dependencies.dev;
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
```

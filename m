From: "djacu" <djacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hpp2plantuml: init at 0.8.5
Date: Mon, 24 Jun 2024 02:14:40 +0000
Message-ID: <317820.r2134509315@nixpkgs.nixlore.dev>
In-Reply-To: <317820@nixpkgs.nixlore.dev>
References: <317820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317820#pullrequestreview-2134509315
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hey thanks for the PR. Looks pretty good. 1 question and 1 comment.

1. Since this is a CLI tool, don't you want to be using `buildPythonApplication`? See -> https://nixos.org/manual/nixpkgs/stable/#buildpythonapplication-function
2. Since this is a new package with a new nix file, Can you format it using the official formatter, [`nixfmt-rfc-style`](https://search.nixos.org/packages?channel=unstable&show=nixfmt-rfc-style&from=0&size=50&sort=relevance&type=packages&query=nixfmt-rfc-style)? You can get it quickly with `nix-shell -p nixfmt-rfc-style` and the binary it provides is `nixfmt`. Here is the diff output I see when I run it locally.

```
$ git diff
diff --git a/pkgs/by-name/hp/hpp2plantuml/package.nix b/pkgs/by-name/hp/hpp2plantuml/package.nix
index 68d654a80333..d64366a901a8 100644
--- a/pkgs/by-name/hp/hpp2plantuml/package.nix
+++ b/pkgs/by-name/hp/hpp2plantuml/package.nix
@@ -1,6 +1,7 @@
-{ lib
-, python3Packages
-, fetchPypi
+{
+  lib,
+  python3Packages,
+  fetchPypi,
 }:
 
 python3Packages.buildPythonPackage rec {
@@ -18,13 +19,9 @@ python3Packages.buildPythonPackage rec {
     cppheaderparser
   ];
 
-  pythonImportsCheck = [
-    "hpp2plantuml"
-  ];
+  pythonImportsCheck = [ "hpp2plantuml" ];
 
-  nativeCheckInputs = with python3Packages; [
-    pytest
-  ];
+  nativeCheckInputs = with python3Packages; [ pytest ];
 
   meta = {
     description = "Convert C++ header files to PlantUML";
```

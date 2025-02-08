From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.{gdsfactory,kfactory,klayout,rectangle-packer,rectpack,ruamel-yaml-string}: init
Date: Sat, 08 Feb 2025 09:57:15 +0000
Message-ID: <355506.rc1947554742@nixpkgs.nixlore.dev>
In-Reply-To: <355506.patch.52ffcb6cd485@nixpkgs.nixlore.dev>
References: <355506@nixpkgs.nixlore.dev> <355506.patch.52ffcb6cd485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355506#discussion_r1947554742
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rectangle-packer/default.nix b/pkgs/development/python-modules/rectangle-packer/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace-fail 'Cython<3.0.0' 'Cython'
> +  '';
> +
> +  pythonImportsCheck = [ "rpack" ];
> +

```diff
diff --git a/pkgs/development/python-modules/rectangle-packer/default.nix b/pkgs/development/python-modules/rectangle-packer/default.nix
index 40514a689f8b..53a58f1246b6 100644
--- a/pkgs/development/python-modules/rectangle-packer/default.nix
+++ b/pkgs/development/python-modules/rectangle-packer/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   setuptools,
   cython,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -30,6 +31,12 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "rpack" ];
 
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  preCheck = ''
+    rm -r rpack
+  '';
+
   meta = with lib; {
     description = "Pack a set of rectangles into a bounding box with minimum area";
     homepage = "https://github.com/Penlect/rectangle-packer";
```

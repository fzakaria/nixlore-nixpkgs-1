From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPython*: allow providing a finalAttrs function
Date: Tue, 14 Jan 2025 13:19:54 +0000
Message-ID: <370232.rc1914798934@nixpkgs.nixlore.dev>
In-Reply-To: <370232.rc1914756420@nixpkgs.nixlore.dev>
References: <370232@nixpkgs.nixlore.dev> <370232.rc1914756420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370232#discussion_r1914798934
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -115,343 +120,343 @@ let
> [...]
> +  unfixed = (lib.toFunction origAttrs) { };
> +  stdenv = unfixed.stdenv or python.stdenv;
> +  drv = stdenv.mkDerivation (transforms genExtraAttrs (lib.toFunction origAttrs));
> +in
>  extendDerivation (
> -  disabled -> throw "${name} not supported for interpreter ${python.executable}"
> -) { } self
> +  unfixed.disabled or false -> throw "${drv.name} not supported for interpreter ${python.executable}"

I meant something like this

```patch
diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index 37e8a353f4f6..44ffead58a7b 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -99,7 +99,6 @@ let
   ];

   cleanAttrs = lib.flip removeAttrs [
-    "disabled"
     "checkPhase"
     "checkInputs"
     "nativeCheckInputs"
@@ -280,6 +279,8 @@ let
     // {
       name = namePrefix + name;

+      __assertionForDisabled = final.disabled or false -> "assertion message";
+
       nativeBuildInputs =
         [
           python
@@ -457,6 +458,4 @@ let
   stdenv = unfixed.stdenv or python.stdenv;
   drv = stdenv.mkDerivation (transforms genExtraAttrs (lib.toFunction origAttrs));
 in
-extendDerivation (
-  unfixed.disabled or false -> throw "${drv.name} not supported for interpreter ${python.executable}"
-) { } (toPythonModule drv)
+(toPythonModule drv)
```

What's important is: `disabled` is filtered out in `cleanAttrs`, so it doesn't work currently!

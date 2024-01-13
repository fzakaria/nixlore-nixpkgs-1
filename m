From: "bzm3r" <bzm3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] doc: improve documentation for trivial text writing functions
Date: Sat, 13 Jan 2024 03:33:23 +0000
Message-ID: <277534.rc1451156977@nixpkgs.nixlore.dev>
In-Reply-To: <277534.patch.b22ec91243c1@nixpkgs.nixlore.dev>
References: <277534@nixpkgs.nixlore.dev> <277534.patch.b22ec91243c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277534#discussion_r1451156977
X-GitHub-Login: bzm3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/trivial-build-helpers.chapter.md b/doc/build-helpers/trivial-build-helpers.chapter.md
> @@ -58,24 +58,108 @@ Variant of `runCommand` that forces the derivation to be built locally, it is no
> [...]
>  
> -Many more commands wrap `writeTextFile` including `writeText`, `writeTextDir`, `writeScript`, and `writeScriptBin`. These are convenience functions over `writeTextFile`.
> +`writeText`, `writeTextDir`, `writeScript`, `writeScriptBin`, `writeShellScript`, and `writeShellScriptBin` are convenience functions over `writeTextFile`.
>  
> -Here are a few examples:
> +These are useful for creating files from Nix expressions, which may be scripts or non-executable text files.
> +
> +Each of these functions will cause a derivation to be realized.  When you coerce the result of each of these functions to a string, it will evaluate to the *store path* of this derivation.

These functions won't cause a derivation to be realized. They will produce derivations as a side effect :sweat_smile: 

For now, they apart from creating a derivation as a side-effect, they will only produce as "direct output" an attribute set. This attribute set will contain at least the attribute `outPath` which is a special attribute as far as Nix-language is concerned.

When an attribute set `a` is string-interpolated as in `${a}`, the machinery will check if `outPath` (which precisely that symbol name) exists as an attribute on `a`: if yes, the value of `outPath` is used. 

These derivations will then later be realized ("made real?", "fully instantiated?") by other build passes. However, at this stage, we know where the artifacts of the derivation will live once made real. This is the `outPath` attribute on a `mkDerivation` style function.

From: "bzm3r" <bzm3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update conventions with repl examples and function (in|out)puts
Date: Fri, 12 Jan 2024 23:31:21 +0000
Message-ID: <280520.rc1451027164@nixpkgs.nixlore.dev>
In-Reply-To: <280520.patch.a731d0cb71c5@nixpkgs.nixlore.dev>
References: <280520@nixpkgs.nixlore.dev> <280520.patch.a731d0cb71c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280520#discussion_r1451027164
X-GitHub-Login: bzm3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/README.md b/doc/README.md
> @@ -184,12 +184,64 @@ In that case, please open an issue about the particular documentation convention
> [...]
> +- Use [definition lists](#definition-lists) to document function arguments, the attributes of such arguments, or any other attribute sets in general. For example:
>  
>    ```markdown
>    # pkgs.coolFunction
> 
>    Description of what `coolFunction` does.
> +
> +  ## Inputs

Regarding function inputs/outputs. I am not so sure about ditching `f :: A -> b -> C` style notation.

Some reasons why it's nice (to me):

* it's very consistent in style, which is helpful when trying to quickly find info
* it's easy to auto-generate (given some doc strings conventions as current RFCs are pushing, or possibly, eventually: a type system)
* it helps communicate that it is very possible to partially evaluate functions. So for instance, if `repeatN :: String -> Integer -> String`, and `"hello" :: String`, we have `repeatN "hello" :: Integer -> String`. Put differently, there are three, equally valid ways to look at `repeatN`: 
1. `repeatN` is a function which takes `String` as input and produces another function `Integer -> String` as output, or 
2. `repeatN` is a function which takes a function `String -> Integer` as input and produces a `String` as output, or 
3. `repeatN` is a function which takes a `String` and `Integer` as input and produces a `String` as output
* it is already a convention used by some Nix IDE tools and documentation
* it is already a convention used by some languages (e.g. Haskell), and similar-ish to the [BNF](https://en.wikipedia.org/wiki/Backus%E2%80%93Naur_form) convention more generally 

Some reasons why its not nice (to me):

* it takes some getting used to (but its knowledge that is helpful in other languages too)
* nothing is said immediately about what `String` is required (having some way to include variable names along with the types would be helpful...)

But I can imagine a convention where we write along with `runCommand :: String -> AttrSet -> String -> Derivation` something like `runCommand :: name -> drvAttr -> buildCommand -> Derivation` so that we have overall:

```
runCommand :: name -> drvAttr -> command -> Derivation
                        :: String -> AttrSet -> String -> Derivation

Returns a derivation realizing a binary executing specified shell commands. 

name :: String
    The name that Nix will append to the store path in the same way that stdenv.mkDerivation uses its name attribute.

drvAttr :: AttrSet
    Attributes to pass to the underlying call to stdenv.mkDerivation.

buildCommand :: String
    Shell commands to run in the derivation builder.
    
Note
    You have to create a file or directory $out for Nix to be able to run the builder successfully.
```

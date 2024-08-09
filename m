From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixpkgs-manual: Document `runCommandWith`, refactor `runCommand{,CC,Local}`
Date: Fri, 09 Aug 2024 11:28:41 +0000
Message-ID: <333262.rc1711296444@nixpkgs.nixlore.dev>
In-Reply-To: <333262.rc1710325966@nixpkgs.nixlore.dev>
References: <333262@nixpkgs.nixlore.dev> <333262.rc1710325966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333262#discussion_r1711296444
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/trivial-build-helpers.chapter.md b/doc/build-helpers/trivial-build-helpers.chapter.md
> @@ -49,17 +99,33 @@ By default `runCommand` runs in a stdenv with no compiler environment, whereas [
> [...]
> +:::
>  
> -This works just like `runCommand`. The only difference is that it also provides a C compiler in `buildCommand`'s environment. To minimize your dependencies, you should only use this if you are sure you will need a C compiler as part of running your command.
>  
>  ## `runCommandLocal` {#trivial-builder-runCommandLocal}
>  
> -Variant of `runCommand` that forces the derivation to be built locally, it is not substituted. This is intended for very cheap commands (<1s execution time). It saves on the network round-trip and can speed up a build.
> +`runCommandLocal :: String -> AttrSet -> String -> Derivation`

When i look at the function definition of `runCommandWith` i see the following:
```nix
  runCommandWith =
    let
      # prevent infinite recursion for the default stdenv value
      defaultStdenv = stdenv;
    in
    {
      # which stdenv to use, defaults to a stdenv with a C compiler, pkgs.stdenv
      stdenv ? defaultStdenv
      # whether to build this derivation locally instead of substituting
    , runLocal ? false
      # extra arguments to pass to stdenv.mkDerivation
    , derivationArgs ? { }
      # name of the resulting derivation
    , name
      # TODO(@Artturin): enable strictDeps always
    }: buildCommand:
```
This would have the following type:
```
runCommandLocal :: String -> {
    name :: name;
    stdenv? :: Derivation;
    runLocal? :: Bool;
    derivationArgs? :: { ... };  <- args forwarded to mkDerivation
  }-> String -> Derivation``
```
If you could use this instead of Attrs i think would be much better.

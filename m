From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixpkgs-manual: Document `runCommandWith`, refactor `runCommand{,CC,Local}`
Date: Fri, 09 Aug 2024 11:36:56 +0000
Message-ID: <333262.rc1711306551@nixpkgs.nixlore.dev>
In-Reply-To: <333262.rc1710324879@nixpkgs.nixlore.dev>
References: <333262@nixpkgs.nixlore.dev> <333262.rc1710324879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333262#discussion_r1711306551
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/trivial-build-helpers.chapter.md b/doc/build-helpers/trivial-build-helpers.chapter.md
> @@ -24,11 +41,44 @@ By default `runCommand` runs in a stdenv with no compiler environment, whereas [
> [...]
> +`runCommandCC :: String -> AttrSet -> String -> Derivation`
> +
> +`runCommand name derivationArgs buildCommand` is a derivation which runs the specified `buildCommand`
> +using the `stdenvNoCC` environment.  `runCommandCC` is similar but uses the default compiler environment.
> +
> +To minimize dependencies, `runCommandCC` should only be used when `buildCommand` needs a C compiler.
> +
> +The arguments `name`, `derivationArgs`, and `buildCommand` have the same types and meaning as for [`runCommandWith`](#trivial-builder-runCommandWith)

```suggestion
The arguments `name`, `derivationArgs`, and `buildCommand` have the same types and meaning as for [`runCommandWith`](#trivial-builder-runCommandWith)

arguments are inherited from [`runCommandWith`](#trivial-builder-runCommandWith)
```

Also we should document the inputs of the function (arguments) following the definition list convention that i posted above.

```
### Inputs

name (String)
: name of the produced derivation
env (AttrSet)
: Additional attributes passed to underlying mkDerivation
buildCommand (String)
: Command that is executed at build time.
```

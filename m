From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] doc/meta: Mention --version as a good usecase for installCheckPhase
Date: Thu, 30 May 2024 13:28:22 +0000
Message-ID: <315616.rc1620720292@nixpkgs.nixlore.dev>
In-Reply-To: <315616.rc1620624960@nixpkgs.nixlore.dev>
References: <315616@nixpkgs.nixlore.dev> <315616.rc1620624960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315616#discussion_r1620720292
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
> @@ -125,17 +125,38 @@ $ cd path/to/nixpkgs
> [...]
>  #### Package tests {#var-meta-tests-packages}
>  
> -Tests that are part of the source package are often executed in the `installCheckPhase`.
> +Tests that are part of the source package are often executed in the `installCheckPhase`. This phase is also suitable for performing a `--version` test for packages that support such flag. Here's an example:
> +
> +```nix
> +# Say the package is git
> +stdenv.mkDerivation(finalAttrs: {

> Do you have a reference for that? [nixos.org/manual/nixpkgs/unstable/#sec-using-stdenv](https://nixos.org/manual/nixpkgs/unstable/#sec-using-stdenv) is still showing `rec`

I assumed that TBH :) The [current docs](https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes) for that don't mention it as a superior way to use `mkDerivation`, but personally I think it is. As for the docs at hand though, I still think it is better to suggest using a function, as it is especially relevant for `passthru.tests` when you want to use `finalAttrs.finalPackage`.

From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixpkgs-manual: Document `runCommandWith`, refactor `runCommand{,CC,Local}`
Date: Fri, 09 Aug 2024 15:56:24 +0000
Message-ID: <333262.rc1711719758@nixpkgs.nixlore.dev>
In-Reply-To: <333262.rc1711710214@nixpkgs.nixlore.dev>
References: <333262@nixpkgs.nixlore.dev> <333262.rc1711710214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333262#discussion_r1711719758
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/trivial-build-helpers.chapter.md b/doc/build-helpers/trivial-build-helpers.chapter.md
> @@ -3,32 +3,118 @@
> [...]
>  
> -By default `runCommand` runs in a stdenv with no compiler environment, whereas [`runCommandCC`](#trivial-builder-runCommandCC) uses the default stdenv, `pkgs.stdenv`.
> +It is a generalized version of `runCommand*`, whose behaviour is controlled via a single attribute set passed
> +as the first argument, and allows specifying `stdenv` freely.
>  
> -`name :: String`
> -:   The name that Nix will append to the store path in the same way that `stdenv.mkDerivation` uses its `name` attribute.
> +### Type

> >      failed to render manual manual.md
> >
> > caused by:
> >         processing included file build-helpers.md from line 12
> >
> > caused by:
> >    processing included file build-helpers/trivial-build-helpers.chapter.md from line 21
> >
> > caused by:
> >      heading in line 14 does not have an id
> 
> Did I get the syntax wrong or is the correct thing to do, manually stuffing a unique anchor id on each type and inputs section?

Yes. Unfortunately the id must be handwritten currently. This was introduced to guarantee stable reference links

From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: document fetchurl more completely, follow doc conventions
Date: Wed, 03 Apr 2024 08:58:47 +0000
Message-ID: <300429.rc1549287992@nixpkgs.nixlore.dev>
In-Reply-To: <300429.patch.c3f10d8083b2@nixpkgs.nixlore.dev>
References: <300429@nixpkgs.nixlore.dev> <300429.patch.c3f10d8083b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300429#discussion_r1549287992
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/fetchers.chapter.md b/doc/build-helpers/fetchers.chapter.md
> @@ -157,27 +157,383 @@ Here are security considerations for this scenario:
> [...]
>    In more concrete terms, if you use any other hash, the [`--insecure` flag](https://curl.se/docs/manpage.html#-k) will be passed to the underlying call to `curl` when downloading content.
>  
> -## `fetchurl` and `fetchzip` {#fetchurl}
> +[]{#fetchurl}
> +## `fetchurl` {#sec-pkgs-fetchers-fetchurl}
>  
> -Two basic fetchers are `fetchurl` and `fetchzip`. Both of these have two required arguments, a URL and a hash. The hash is typically `hash`, although many more hash algorithms are supported. Nixpkgs contributors are currently recommended to use `hash`. This hash will be used by Nix to identify your source. A typical usage of `fetchurl` is provided below.
> +`fetchurl` returns a derivation which downloads content from a given URL and stores the unaltered contents within the Nix store.

```suggestion
`fetchurl` returns a [fixed-output derivation](https://nixos.org/manual/nix/stable/glossary.html#gloss-fixed-output-derivation) which downloads content from a given URL and stores the unaltered contents within the Nix store.
```

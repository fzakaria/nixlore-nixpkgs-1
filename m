From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make urbit vera 3.0 be the latest on nixos
Date: Sun, 12 May 2024 22:01:41 +0000
Message-ID: <310890.c2106387509@nixpkgs.nixlore.dev>
In-Reply-To: <310890@nixpkgs.nixlore.dev>
References: <310890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310890#issuecomment-2106387509
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Looks like you got the hash for x86_64-linux wrong:
> > ```
> > error: hash mismatch in fixed-output derivation '/nix/store/qvynrkgbwmg626v2lqq3cb1brbix5cb8-source.drv':
> >          specified: sha256-wQY3I/HM816vI2NYAvtaYDga64n3nkUEtNd6G8w3hgU=
> >             got:    sha256-ip35d9YgwFEkNb+1h+8WYBgUm+QlckvHhlAT69TpeYg=
> > ```
> 
> Those were the hashes I got when I downloaded the zip. @pluiedev What is the best way to get the hash correctly for Nix? I'll go back and I'll do it the right way. I am very new to this language..

There's a bunch of different options, in order of decreasing convenience and (generally) increasing versatility:
- Prefetching using [nurl](https://github.com/nix-community/nurl). Super convenient, generates exactly how `src` should look like given a single URL and, optionally, a revision. This works great for things like `fetchFromGitHub`, but at the moment it doesn't support `fetchzip`, so you can't use this in this specific case.
- Prefetching using the built-in [nix-prefetch-url](https://nixos.org/manual/nix/stable/command-ref/nix-prefetch-url.html), which is simple to use but quite annoying as it outputs a base-32 hash instead of the more modern base-64 hash, and there's quite literally no way to change that (also, you need to remember to add `--unpack` if you use a fetcher that unpacks a downloaded archive like `fetchzip` or `fetchFromGitHub`)
- Prefetching using [nix-prefetch](https://github.com/msteen/nix-prefetch), which is significantly clunkier to use IMO (I still haven't figured out how to use it myself) but it does support a lot more fetchers than nurl and supports more output options.
- And finally, not prefetching at all, and just setting the hash to an empty string, `lib.fakeHash`, `lib.fakeSha256` or `sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=`. All of them are equivalent and just supply a fake hash for Nix to validate against. Nix would then tell you the right hash as it tries to build the package, which you then can paste into the expression. This works for *all* cases where you'd want a hash for something, regardless of the fetcher used.

See https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#sources and https://nixos.org/manual/nixpkgs/unstable/#chap-pkgs-fetchers for more info about hashes, fetchers, all that stuff

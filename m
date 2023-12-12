From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Changes to build GHC 9.8 (and HLS) on `aarch64-darwin`
Date: Tue, 12 Dec 2023 12:17:43 +0000
Message-ID: <273710.rc1423910425@nixpkgs.nixlore.dev>
In-Reply-To: <273710.patch.c238ff1fff06@nixpkgs.nixlore.dev>
References: <273710@nixpkgs.nixlore.dev> <273710.patch.c238ff1fff06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273710#discussion_r1423910425
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
> @@ -48,27 +49,119 @@ self: super: {
> [...]
> -  RSA = dontCheck super.RSA; # https://github.com/GaloisInc/RSA/issues/14
> -  github = dontCheck super.github; # hspec upper bound exceeded; https://github.com/phadej/github/pull/341
> -  binary-orphans = dontCheck super.binary-orphans; # tasty upper bound exceeded; https://github.com/phadej/binary-orphans/commit/8ce857226595dd520236ff4c51fa1a45d8387b33
> 
> -  # https://github.com/jgm/skylighting/issues/55
> -  skylighting-core = dontCheck super.skylighting-core;
> +  # Because we're using hspec-core-2.11.7 :)
> +  hspec-api = unmarkBroken super.hspec-api;

```suggestion
  hspec-api = doDistribute (unmarkBroken super.hspec-api);
```

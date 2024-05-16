From: "birkb" <birkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ko: 0.15.2 -> 0.15.3
Date: Thu, 16 May 2024 20:13:04 +0000
Message-ID: <312273.c2116099122@nixpkgs.nixlore.dev>
In-Reply-To: <312273@nixpkgs.nixlore.dev>
References: <312273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312273#issuecomment-2116099122
X-GitHub-Login: birkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @birkb
> 
> I managed to get nurl working:
> 
> ```
> nurl https://github.com/ko-build/ko 2a4c12f410f678ee72c2dcd8036ceb1b9b113c10
> $ nix flake prefetch --extra-experimental-features 'nix-command flakes' --json github:ko-build/ko/2a4c12f410f678ee72c2dcd8036ceb1b9b113c10
> fetchFromGitHub {
>   owner = "ko-build";
>   repo = "ko";
>   rev = "2a4c12f410f678ee72c2dcd8036ceb1b9b113c10";
>   hash = "sha256-H/S2TNzUIAjHDCrfQ3pkHC3yVf1k1DYkR5eBme8Cuq4=";
> }
> ```
> 
> The one thing that I noticed is that `rev` is the commit SHA, rather than `refs/tags/v1.15.3` ... will that be an issue?

Btw. this works too:
```shell
nix-shell -p nurl

nurl https://github.com/ko-build/ko v0.15.3
$ nix flake prefetch --extra-experimental-features 'nix-command flakes' --json github:ko-build/ko/v0.15.3
fetchFromGitHub {
  owner = "ko-build";
  repo = "ko";
  rev = "v0.15.3";
  hash = "sha256-H/S2TNzUIAjHDCrfQ3pkHC3yVf1k1DYkR5eBme8Cuq4=";
}
```

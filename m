From: "redyf" <redyf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.2.8 -> 0.3.0
Date: Fri, 26 Jul 2024 15:51:03 +0000
Message-ID: <329959.c2253041444@nixpkgs.nixlore.dev>
In-Reply-To: <329959@nixpkgs.nixlore.dev>
References: <329959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329959#issuecomment-2253041444
X-GitHub-Login: redyf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It's already merged in.
> 
> For some reason nix flake update still results in 2.8 for me, but I just used overriteAttr in the mean time 👍
> 
> ```nix
> { pkgs, pkgs-unstable, lib, ... }: 
> let
>   p = pkgs-unstable.ollama.overrideAttrs (oldAttrs: rec {
>     inherit (oldAttrs) pname;
>     version = "0.3.0";
>     src = pkgs.fetchFromGitHub {
>       owner = "ollama";
>       repo = "ollama";
>       rev = "v${version}";
>       hash = "sha256-69CpRAggx6a1NJq+CA9QliXuUbDgC1ERRuA3y17KVAM=";
>       fetchSubmodules = true;
>     };   
>   });
> in {
>   environment.systemPackages = [ p ];
>   services.ollama = {
>     package = p;
>     enable = true;
>     # ...
>     };
>   };
> }
> ```

It usually takes a few days for the package to be propagated across nixpkgs, so don't worry. Should be available soon :smile:

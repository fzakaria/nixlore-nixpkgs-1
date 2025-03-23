From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/build-nixos-manual: run on aarch64-linux too and upload the result
Date: Sun, 23 Mar 2025 12:29:07 +0000
Message-ID: <391928.rc2009101531@nixpkgs.nixlore.dev>
In-Reply-To: <391928.rc2009100478@nixpkgs.nixlore.dev>
References: <391928@nixpkgs.nixlore.dev> <391928.rc2009100478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391928#discussion_r2009101531
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/manual-nixos-v2.yml b/.github/workflows/manual-nixos-v2.yml
> @@ -34,7 +34,17 @@ jobs:
> [...]
> +          authToken: "${{ secrets.CACHIX_AUTH_TOKEN }}"
>  
>        - name: Building NixOS manual
> -        run: NIX_PATH=nixpkgs=$(pwd) nix-build --option restrict-eval true nixos/release.nix -A manual.x86_64-linux
> +        run: |
> +          export NIX_PATH=nixpkgs=$(pwd)
> +          nix-build --option restrict-eval true nixos/release.nix -A manual.x86_64-linux -o result-x86_64-linux
> +          nix-build --option restrict-eval true nixos/release.nix -A manual.aarch64-linux -o result-aarch64-linux

Okay, should I send a PR or you?

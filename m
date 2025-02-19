From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydra: 0-unstable-2025-02-12 -> 0-unstable-2025-04-07
Date: Wed, 19 Feb 2025 04:24:12 +0000
Message-ID: <382171.rc1960931078@nixpkgs.nixlore.dev>
In-Reply-To: <382171.rc1960930102@nixpkgs.nixlore.dev>
References: <382171@nixpkgs.nixlore.dev> <382171.rc1960930102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382171#discussion_r1960931078
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hydra/package.nix b/pkgs/by-name/hy/hydra/package.nix
> @@ -119,30 +119,30 @@ let
> [...]
> +        nix.libs.nix-perl-bindings
>          git
>        ];
>    };
>  
> -  nix-eval-jobs' = nix-eval-jobs.overrideAttrs (_: {
> -    version = "2.25.0-unstable-2025-02-13";
> +  nix-eval-jobs' = (nix-eval-jobs.override { inherit nix; }).overrideAttrs (_: {

It also looks like `nix-eval-jobs`'s Nix version should not be changed if possible: https://github.com/NixOS/nixpkgs/blob/d74a2335ac9c133d6bbec9fc98d91a77f1604c1f/pkgs/tools/package-management/nix-eval-jobs/default.nix#L37-L40

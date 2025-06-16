From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] command-not-found: disable by default, simplify, document
Date: Mon, 16 Jun 2025 14:02:41 +0000
Message-ID: <416425.rc2150092326@nixpkgs.nixlore.dev>
In-Reply-To: <416425.rc2149876817@nixpkgs.nixlore.dev>
References: <416425@nixpkgs.nixlore.dev> <416425.rc2149876817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416425#discussion_r2150092326
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/command-not-found/command-not-found.nix b/nixos/modules/programs/command-not-found/command-not-found.nix
> @@ -33,10 +33,16 @@ in
>  
>      enable = lib.mkOption {
>        type = lib.types.bool;
> -      default = true;
> +      default = false;

There is [config.nixpkgs.source != null](https://search.nixos.org/options?channel=25.05&show=nixpkgs.flake.source&from=0&size=50&sort=relevance&type=packages&query=nixpkgs.flake) which could be used as a default.

Though, there is no guarantee that this will catch all systems using a flake. `nixpkgs.flake.source` is only set by default if `nixpkgs.lib.nixosSystem` is used to construct the `nixosConfiguration`. But this should be the case for most flakes users.

Still worthwhile considering I guess.

From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/nixpkgs: add option to specify Nixpkgs source path
Date: Mon, 20 Jan 2025 18:13:30 +0000
Message-ID: <373201.rc1922740475@nixpkgs.nixlore.dev>
In-Reply-To: <373201.rc1922726784@nixpkgs.nixlore.dev>
References: <373201@nixpkgs.nixlore.dev> <373201.rc1922726784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373201#discussion_r1922740475
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -218,6 +218,34 @@ runCmd() {
> [...]
> +    # Try config.nixpkgs.source from NixOS config
> +    if nixpkgsPath=$(test -n "$NIXOS_CONFIG" && runCmd nix-instantiate --eval --expr "
> +     (import <nixpkgs/nixos> {
> +       configuration = {
> +         imports = [ $NIXOS_CONFIG ];
> +         _module.check = false;
> +       };
> +     }).config.nixpkgs.source

> It's fundamentally impossible to make configuration.nix specify Nixpkgs and it be used consistently

My initial proposal was to use `callPackage` (or similar) to fill in the arguments of `configuration.nix` and extract `nixpkgs.source`, without using `evalModules`. This works reliably with the only limitation that `nixpkgs.source` must not depend on any of the module arguments and be set directly in `configuration.nix`.

> The real solution is to abandon the idea of "configuration.nix can reproduce the system"

Yes, but even then it's a letdown that you can't have a self-contained expression to describe a system reproducibly.
It means you'll never be able to just copy-paste, build and get the same system.

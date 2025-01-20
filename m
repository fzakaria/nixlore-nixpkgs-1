From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/nixpkgs: add option to specify Nixpkgs source path
Date: Mon, 20 Jan 2025 17:54:41 +0000
Message-ID: <373201.rc1922726784@nixpkgs.nixlore.dev>
In-Reply-To: <373201.patch.d6215d0a6046@nixpkgs.nixlore.dev>
References: <373201@nixpkgs.nixlore.dev> <373201.patch.d6215d0a6046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373201#discussion_r1922726784
X-GitHub-Login: infinisil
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

I'm really not a fan of this. It's fundamentally impossible to make `configuration.nix` specify Nixpkgs and it be used consistently, you always end up with the same problematic cases, such as:
- A separate Nixpkgs is needed to "bootstrap" the eval, like the `<nixpkgs>` here. And this is not reproducible in general.
- Upgrades across Nixpkgs versions are problematic, because some module might not evaluate with both the older and newer Nixpkgs (the `_module.check` can't ignore everything)

The real solution is to abandon the idea of "`configuration.nix` can reproduce the system" and switch to "`system.nix`/`flake.nix`/`default.nix` can reproduce the system", where that entry-point file depends on `configuration.nix`. That's something that Flakes got right, and it's also the direction I've indicated with https://github.com/NixOS/nixpkgs/pull/333788. This way there's none of the above problems.

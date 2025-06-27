From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fanctrl: init at 1.0.3; add nixos module
Date: Fri, 27 Jun 2025 14:02:31 +0000
Message-ID: <388514.rc2172116291@nixpkgs.nixlore.dev>
In-Reply-To: <388514.patch.cfe95170f104@nixpkgs.nixlore.dev>
References: <388514@nixpkgs.nixlore.dev> <388514.patch.cfe95170f104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388514#discussion_r2172116291
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/fw-fanctrl.nix b/nixos/modules/hardware/fw-fanctrl.nix
> @@ -0,0 +1,132 @@
> [...]
> +    };
> +
> +    config = lib.mkOption {
> +      default = { };
> +      description = ''
> +        Additional config entries for the fw-fanctrl service (documentation: https://github.com/TamtamHero/fw-fanctrl/blob/main/doc/configuration.md)
> +      '';
> +      type = lib.types.submodule {

One final suggestion (if I haven't missed anything): Consider converting this to a freeform module and use `pkgs.formats.json` for the type and to build the json file for the user-specified config below (see [the alertmanager-ntfy module](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/monitoring/prometheus/alertmanager-ntfy.nix) (lines 11, 12 and 35) for example).

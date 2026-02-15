From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Flatpak: NixOS-integrated Flatpak package management
Date: Sun, 15 Feb 2026 22:58:08 +0000
Message-ID: <347605.rc2810066167@nixpkgs.nixlore.dev>
In-Reply-To: <347605.patch.6f3177c98c29@nixpkgs.nixlore.dev>
References: <347605@nixpkgs.nixlore.dev> <347605.patch.6f3177c98c29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347605#discussion_r2810066167
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/flatpak.nix b/nixos/modules/services/desktops/flatpak.nix
> @@ -22,12 +62,90 @@ in
> [...]
> +          };
> +        };
> +        duringBuild = lib.mkOption {
> +          type = lib.types.bool;
> +          default = false;
> +          description = "Whether to update Flatpak packages during system rebuild.";
> +        };
> +      };

If I’m not wrong, this option is wrongly named and IMO also does currently not do what you probably intended to do.

1. `duringBuild` implies updating the flatpak packages during building of the system configuration. However, building != activating. In the current implementation, a better name would be `duringActivation`.
    - Building is what e.g. `nixos-rebuild build` does. That does not actually change your system, it just builds the config & stores the result into the Nix store.
    - The difference triggered by this option is in the activation of the configuration. E.g. `nixos-rebuild switch` does activate the new system config (after also building it, if required).

2. And that’s the bigger problem. Activation does not only happen on switching from one config to the next. On every boot, the config selected from the bootloader is also activated (as documented in the option [system.activationScripts](https://nixos.org/manual/nixos/stable/options#opt-system.activationScripts)). Hence the proper description would be "Whether to update Flatpak packages on each reboot or switch.".

If the second point is unattended, a check needs to implemented to only execute the update when the config is actually switched. In my own configs, I have an example activationScript which is only executed on switches, see [this line](https://github.com/Zocker1999NET/server/blob/e6d587addfbde56b137ddb706fc2c0c114ba547a/nix/nixosProfiles/common.nix#L181).

From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] extest: init at 1.0.2
Date: Thu, 29 Feb 2024 08:03:09 +0000
Message-ID: <269881.rc1507163851@nixpkgs.nixlore.dev>
In-Reply-To: <269881.patch.4250fe63b8ed@nixpkgs.nixlore.dev>
References: <269881@nixpkgs.nixlore.dev> <269881.patch.4250fe63b8ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269881#discussion_r1507163851
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -114,6 +116,15 @@ in {
> [...]
> +    extest.enable = mkOption {
> +      type = types.bool;
> +      default = false;
> +      description = lib.mdDoc ''
> +        Load the extest library into Steam, to translate X11 input events to
> +        uinput events (e.g. for using Steam Input on Wayland)
> +      '';
> +    };

Prefer `mkEnableOption`, e.g. `extest.enable = mkEnableOption "the extest library for Steam, to translate X11 input events to uinput events (e.g. for using Steam Input on Wayland)"`

https://github.com/NixOS/nixpkgs/blob/15e23a00afbf2b16ec95561c2011a92ce587b3d0/lib/options.nix#L91-L105

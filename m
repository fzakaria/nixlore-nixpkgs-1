From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services/hardware/undervolt: Fix several issues
Date: Thu, 20 Jun 2024 20:11:37 +0000
Message-ID: <320288.rc1648076871@nixpkgs.nixlore.dev>
In-Reply-To: <320288.patch.a9507243728e@nixpkgs.nixlore.dev>
References: <320288@nixpkgs.nixlore.dev> <320288.patch.a9507243728e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320288#discussion_r1648076871
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/undervolt.nix b/nixos/modules/services/hardware/undervolt.nix
> @@ -25,19 +35,23 @@ let
> [...]
> +
>    options.services.undervolt = {
>      enable = mkEnableOption ''
> -       Undervolting service for Intel CPUs.
> +      Undervolting service for Intel CPUs.
>  
> -       Warning: This service is not endorsed by Intel and may permanently damage your hardware. Use at your own risk
> +      Warning: This service is not endorsed by Intel and may permanently damage your hardware. Use at your own risk!

nit: period is appended here when using `mkEnableOption`, so this should be reworded to not have `!.` at the end, or use `mkOption` itself.

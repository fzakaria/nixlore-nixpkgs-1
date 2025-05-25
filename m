From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/common-config: Enable ACPI_DEBUG
Date: Sun, 25 May 2025 15:33:42 +0000
Message-ID: <410324.rc2106235144@nixpkgs.nixlore.dev>
In-Reply-To: <410324.rc2106161572@nixpkgs.nixlore.dev>
References: <410324@nixpkgs.nixlore.dev> <410324.rc2106161572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410324#discussion_r2106235144
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -134,6 +134,15 @@ let
>          # APEI Generic Hardware Error Source
>          ACPI_APEI_GHES = (option yes);
>  
> +        # Without this, on some hardware the kernel fails at some
> +        # point after the EFI stub has executed but before a console
> +        # is set up.
> +        # TODO: Figure out why that happens, in case this doesn't fix
> +        # it for some hardware.

That's fair. And considering the diff in the configfile itself is literally just the addition of `ACPI_DEBUG`, I doubt there's anything else one could configure to fix the same things. I'll just remove the  TODO.

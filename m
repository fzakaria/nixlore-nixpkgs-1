From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxKernel.packages.new-lg4ff: 0-unstable-2024-11-25 -> 0.5.0
Date: Sun, 08 Jun 2025 07:17:31 +0000
Message-ID: <411809.rc2134485311@nixpkgs.nixlore.dev>
In-Reply-To: <411809.rc2112415388@nixpkgs.nixlore.dev>
References: <411809@nixpkgs.nixlore.dev> <411809.rc2112415388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411809#discussion_r2134485311
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/new-lg4ff/default.nix b/pkgs/os-specific/linux/new-lg4ff/default.nix
> @@ -7,20 +7,24 @@
> [...]
>      substituteInPlace Makefile --replace-fail "modules_install" "INSTALL_MOD_PATH=$out modules_install"
>      sed -i '/depmod/d' Makefile
>      sed -i "10i\\\trmmod hid-logitech 2> /dev/null || true" Makefile
>      sed -i "11i\\\trmmod hid-logitech-new 2> /dev/null || true" Makefile
> +
> +    # Fake the CONFIG_LOGIWHEELS_FF config option, so it builds for 6.15
> +    sed -i '1i\#ifndef CONFIG_LOGIWHEELS_FF\n#define CONFIG_LOGIWHEELS_FF 1\n#endif' hid-lg4ff.c
> +    sed -i '1i\#ifndef CONFIG_LOGIWHEELS_FF\n#define CONFIG_LOGIWHEELS_FF 1\n#endif' hid-lg.c

Hi.
I assume this is compiling for the Logitech wheels by default. Right?
Would you also enable the on wheel LEDs by setting CONFIG_LEDS_CLASS?
I created a PR for this before, but I think your approach is better as it lets you disable it.

The driver checks for the models that have LEDs so it should be fine to enable it by default when CONFIG_LOGIWHEELS_FF is set:
https://github.com/berarma/new-lg4ff/blob/2092db19f7b40854e0427a1b2e39eda9f8d0c3cd/hid-lg4ff.c#L2400

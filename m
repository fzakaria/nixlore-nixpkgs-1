From: "amadejkastelic" <amadejkastelic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxKernel.packages.new-lg4ff: 0-unstable-2024-11-25 -> 0.5.0
Date: Sat, 14 Jun 2025 12:54:57 +0000
Message-ID: <411809.rc2146931979@nixpkgs.nixlore.dev>
In-Reply-To: <411809.rc2112415388@nixpkgs.nixlore.dev>
References: <411809@nixpkgs.nixlore.dev> <411809.rc2112415388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411809#discussion_r2146931979
X-GitHub-Login: amadejkastelic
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

Removed the option and made it the default. We could make it optional with overrides, but I don't really see a reason to.

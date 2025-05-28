From: "amadejkastelic" <amadejkastelic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxKernel.packages.new-lg4ff: 0-unstable-2024-11-25 -> 0.5.0
Date: Wed, 28 May 2025 17:29:40 +0000
Message-ID: <411809.rc2112415388@nixpkgs.nixlore.dev>
In-Reply-To: <411809.patch.8c5fec751584@nixpkgs.nixlore.dev>
References: <411809@nixpkgs.nixlore.dev> <411809.patch.8c5fec751584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411809#discussion_r2112415388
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

Any other ideas or is this ok? This makes it so the module builds even if CONFIG_LOGIWHEELS_FF=y is not set in user's kernel.

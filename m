From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxKernel.packages.new-lg4ff: 0-unstable-2024-11-25 -> 0.5.0
Date: Sat, 21 Jun 2025 06:12:25 +0000
Message-ID: <411809.rc2159884130@nixpkgs.nixlore.dev>
In-Reply-To: <411809.patch.8c5fec751584@nixpkgs.nixlore.dev>
References: <411809@nixpkgs.nixlore.dev> <411809.patch.8c5fec751584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411809#discussion_r2159884130
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/new-lg4ff/default.nix b/pkgs/os-specific/linux/new-lg4ff/default.nix
> @@ -25,17 +25,23 @@ stdenv.mkDerivation {
> [...]
> -  ];
> +  preConfigure = ''
> +    makeFlagsArray+=(
> +      KVERSION="${kernel.modDirVersion}"
> +      KDIR="${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
> +      KCFLAGS="-DCONFIG_LOGIWHEELS_FF -DCONFIG_LEDS_CLASS"
> +    )
> +  '';

Just a curiosity, what's the difference between using `makeFlagsArray+=` in `preConfigure` and using `makeFlags` directly?

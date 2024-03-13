From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Refactor flashprog
Date: Wed, 13 Mar 2024 22:48:25 +0000
Message-ID: <291897.rc1523999174@nixpkgs.nixlore.dev>
In-Reply-To: <291897.rc1513465877@nixpkgs.nixlore.dev>
References: <291897@nixpkgs.nixlore.dev> <291897.rc1513465877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291897#discussion_r1523999174
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flashprog/package.nix b/pkgs/by-name/fl/flashprog/package.nix
> @@ -24,19 +26,29 @@ stdenv.mkDerivation rec {
> [...]
> +    "libinstall"
> +    "PREFIX=$(out)"
> +    "CONFIG_JLINK_SPI=${yesNo with_jlink}"
> +    "CONFIG_LINUX_GPIO_SPI=${yesNo (stdenv.isLinux && with_gpio)}"
> +    "CONFIG_ENABLE_LIBPCI_PROGRAMMERS=${yesNo (!stdenv.isDarwin)}"
> +    "CONFIG_INTERNAL_X86=${yesNo (!(stdenv.isDarwin && stdenv.isx86_64))}"
> +    "CONFIG_INTERNAL_DMI=${yesNo (!(stdenv.isDarwin && stdenv.isx86_64))}"
> +    "CONFIG_RAYER_SPI=${yesNo (!(stdenv.isDarwin && stdenv.isx86_64))}"

> Aren't the outer () optional?

I learned this the bad way: ! almost always requires ()

From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Refactor flashprog
Date: Wed, 06 Mar 2024 19:54:16 +0000
Message-ID: <291897.rc1515079685@nixpkgs.nixlore.dev>
In-Reply-To: <291897.rc1513465877@nixpkgs.nixlore.dev>
References: <291897@nixpkgs.nixlore.dev> <291897.rc1513465877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291897#discussion_r1515079685
X-GitHub-Login: felixsinger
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

I agree, please remove.

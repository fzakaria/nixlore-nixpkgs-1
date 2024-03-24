From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Refactor flashprog
Date: Sun, 24 Mar 2024 20:38:15 +0000
Message-ID: <291897.rc1536906748@nixpkgs.nixlore.dev>
In-Reply-To: <291897.patch.306fe56f63d8@nixpkgs.nixlore.dev>
References: <291897@nixpkgs.nixlore.dev> <291897.patch.306fe56f63d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291897#discussion_r1536906748
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flashprog/package.nix b/pkgs/by-name/fl/flashprog/package.nix
> @@ -24,24 +26,36 @@ stdenv.mkDerivation rec {
> [...]
> +      "libinstall"
> +      "PREFIX=$(out)"
> +      "CONFIG_JLINK_SPI=${yesNo withJlink}"
> +      "CONFIG_LINUX_GPIO_SPI=${yesNo withGpio}"
> +      "CONFIG_ENABLE_LIBPCI_PROGRAMMERS=${yesNo (!stdenv.isDarwin)}"
> +      "CONFIG_INTERNAL_X86=${yesNo (!(stdenv.isDarwin && stdenv.isx86_64))}"
> +      "CONFIG_INTERNAL_DMI=${yesNo (!(stdenv.isDarwin && stdenv.isx86_64))}"
> +      "CONFIG_RAYER_SPI=${yesNo (!(stdenv.isDarwin && stdenv.isx86_64))}"

```suggestion
      "CONFIG_RAYER_SPI=${yesNo (!stdenv.isx86_64)}"
```

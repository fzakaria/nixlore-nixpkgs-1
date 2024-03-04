From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Refactor flashprog
Date: Mon, 04 Mar 2024 13:19:59 +0000
Message-ID: <291897.rc1511151435@nixpkgs.nixlore.dev>
In-Reply-To: <291897.patch.306fe56f63d8@nixpkgs.nixlore.dev>
References: <291897@nixpkgs.nixlore.dev> <291897.patch.306fe56f63d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291897#discussion_r1511151435
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flashprog/package.nix b/pkgs/by-name/fl/flashprog/package.nix
> @@ -24,19 +26,31 @@ stdenv.mkDerivation rec {
> [...]
> +    "CONFIG_LINUX_GPIO_SPI=no"
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    "CONFIG_ENABLE_LIBPCI_PROGRAMMERS=no"
> +  ] ++ lib.optionals (stdenv.isDarwin && stdenv.isx86_64) [
> +    "CONFIG_INTERNAL_X86=no"
> +    "CONFIG_INTERNAL_DMI=no"
> +    "CONFIG_RAYER_SPI=no"
> +  ];

A curiousity:
These Make variables accept "yes" as argument?
If yes then you can rewrite this more explicitly as

```suggestion
  makeFlags = let
    yesNo = flag: if flag then "yes" else "no";
  in [
    "libinstall"   
    "PREFIX=$(out)"
    "CONFIG_JLINK_SPI=${yesNo with_jlink}"
    "CONFIG_LINUX_GPIO_SPI=${yesNo (stdenv.isLinux && with_gpio)}"
    "CONFIG_ENABLE_LIBPCI_PROGRAMMERS=${yesNo (!stdenv.isDarwin)}"
    "CONFIG_INTERNAL_X86=${yesNo (!(stdenv.isDarwin && stdenv.isx86_64))}"
    "CONFIG_INTERNAL_DMI=${yesNo (!(stdenv.isDarwin && stdenv.isx86_64))}"
    "CONFIG_RAYER_SPI=${yesNo (!(stdenv.isDarwin && stdenv.isx86_64))}"
  ];
```

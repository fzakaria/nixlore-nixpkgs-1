From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Refactor flashprog
Date: Mon, 04 Mar 2024 14:21:04 +0000
Message-ID: <291897.rc1511241915@nixpkgs.nixlore.dev>
In-Reply-To: <291897.rc1511151435@nixpkgs.nixlore.dev>
References: <291897@nixpkgs.nixlore.dev> <291897.rc1511151435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291897#discussion_r1511241915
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

It has the advantage of being explicit and not relying on hidden defaults - think in the hypothesis that in a future release they mark all such add-ons as "disabled by default".

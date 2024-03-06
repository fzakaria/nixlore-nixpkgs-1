From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Refactor flashprog
Date: Wed, 06 Mar 2024 19:39:16 +0000
Message-ID: <291897.rc1515063215@nixpkgs.nixlore.dev>
In-Reply-To: <291897.rc1511151435@nixpkgs.nixlore.dev>
References: <291897@nixpkgs.nixlore.dev> <291897.rc1511151435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291897#discussion_r1515063215
X-GitHub-Login: felixsinger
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

I liked the state before, because it was easily visible which libraries (don't) work under certain conditions.

On the other hand, not every programmer has or needs its own library, as it is the case for libgpio. Some are based on libpci and others libusb. So the new way gives more control over which specific functions (programmers here) should be enabled and it ensures the actual state of the options. I like that.

I know some cases which use NixOS for their embedded solutions and also use flashprog. That definitely will be beneficial.

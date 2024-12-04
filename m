From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.cryptodev: 1.13 -> 1.14
Date: Wed, 04 Dec 2024 21:06:23 +0000
Message-ID: <359871.rc1870279712@nixpkgs.nixlore.dev>
In-Reply-To: <359871.rc1868058778@nixpkgs.nixlore.dev>
References: <359871@nixpkgs.nixlore.dev> <359871.rc1868058778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359871#discussion_r1870279712
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/cryptodev/default.nix b/pkgs/os-specific/linux/cryptodev/default.nix
> @@ -2,28 +2,20 @@
> [...]
>    kernel ? false,
>  }:
>  
> -stdenv.mkDerivation rec {
> -  pname = "cryptodev-linux-1.13";
> -  name = "${pname}-${kernel.version}";
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "cryptodev-linux-1.14";

@SuperSandro2000 Thanks for the review! I've removed the code that appended the kernel version to the derivation name and applied the remaining fixes you suggested. Now it mostly does what other out-of-tree modules do as well.

From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Fri, 24 Jan 2025 02:45:18 +0000
Message-ID: <365057.rc1928011832@nixpkgs.nixlore.dev>
In-Reply-To: <365057.rc1927971986@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev> <365057.rc1927971986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#discussion_r1928011832
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kerberos/krb5.nix b/pkgs/development/libraries/kerberos/krb5.nix
> @@ -86,11 +86,7 @@ stdenv.mkDerivation rec {
> [...]
>    buildInputs =
>      [ openssl ]
> -    ++ lib.optionals (
> -      stdenv.hostPlatform.isLinux
> -      && stdenv.hostPlatform.libc != "bionic"
> -      && !(stdenv.hostPlatform.useLLVM or false)
> -    ) [ keyutils ]
> +    ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.libc != "bionic") [ keyutils ]

It was some sort of infinite recursion problem or weird bootstrap fix I bisected it to when I looked at it. No longer a problem these days.

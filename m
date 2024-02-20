From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jaxlib: fix #282184 and migrate to cuda redist packages
Date: Tue, 20 Feb 2024 05:30:49 +0000
Message-ID: <288857.rc1495262124@nixpkgs.nixlore.dev>
In-Reply-To: <288857.rc1493852835@nixpkgs.nixlore.dev>
References: <288857@nixpkgs.nixlore.dev> <288857.rc1493852835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288857#discussion_r1495262124
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
> @@ -137,8 +169,43 @@ let
> [...]
>    arch =
>      # KeyError: ('Linux', 'arm64')
> -    if stdenv.hostPlatform.isLinux && stdenv.hostPlatform.linuxArch == "arm64" then "aarch64"
> -    else stdenv.hostPlatform.linuxArch;
> +    if effectiveStdenv.hostPlatform.isLinux && effectiveStdenv.hostPlatform.linuxArch == "arm64" then "aarch64"
> +    else effectiveStdenv.hostPlatform.linuxArch;
> +
> +  xla = effectiveStdenv.mkDerivation {

ah good point. done in 6e0570c

From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jaxlib: fix #282184 and migrate to cuda redist packages
Date: Mon, 19 Feb 2024 00:56:26 +0000
Message-ID: <288857.rc1493898545@nixpkgs.nixlore.dev>
In-Reply-To: <288857.rc1493852835@nixpkgs.nixlore.dev>
References: <288857@nixpkgs.nixlore.dev> <288857.rc1493852835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288857#discussion_r1493898545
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

It additionally applies a patch from upstream that's necessary to fix the build and calls patchShebangs on build scripts. Perhaps there's a more lightweight way of expressing this?

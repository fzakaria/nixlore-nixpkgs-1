From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jaxlib: fix #282184 and migrate to cuda redist packages
Date: Mon, 19 Feb 2024 02:08:27 +0000
Message-ID: <288857.rc1493928864@nixpkgs.nixlore.dev>
In-Reply-To: <288857.rc1493852835@nixpkgs.nixlore.dev>
References: <288857@nixpkgs.nixlore.dev> <288857.rc1493852835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288857#discussion_r1493928864
X-GitHub-Login: SomeoneSerge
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

I guess that's fine, I'm just thinking this is maybe a bit misleading in that the output isn't actually the (built) xla. Maybe we adjust the pname accordingly so it shows up nicely in `nom` and in `nix-tree`. I was thinking of something like `"xla-src"`, mimicking (unmerged) https://github.com/NixOS/nixpkgs/blob/83660f917bfdaa82a8a6344c82286ac8ad616378/pkgs/build-support/fetchgithub/default.nix#L3

Anyway, this is yak shaving...

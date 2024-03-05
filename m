From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dcgm: 3.2.5 -> 3.3.5, etc.
Date: Tue, 05 Mar 2024 19:26:11 +0000
Message-ID: <292459.rc1513381930@nixpkgs.nixlore.dev>
In-Reply-To: <292459.rc1513148399@nixpkgs.nixlore.dev>
References: <292459@nixpkgs.nixlore.dev> <292459.rc1513148399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292459#discussion_r1513381930
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/dcgm/default.nix b/pkgs/os-specific/linux/dcgm/default.nix
> @@ -123,7 +124,7 @@ in gcc11Stdenv.mkDerivation rec {
>      fmt_9
>      jsoncpp-static
>      libevent-nossl-static
> -    yaml-cpp
> +    yaml-cpp-static

Do you mean for `yaml-cpp` specifically or for all dependencies? Some of them must be static for DCGM's build system to work (unless we patch it). However, DCGM's build is optimized for docker-based or RPM/Deb packaging, which doesn't have the same guarantees that Nix provides. Ideally, we'd probably not use static for any dependencies.

That said, I'm not interested in maintaining patches to DCGM's CMake build system and it's closure is already enormous, so it's not a meaningful cost. If we are able to get away with dynamic dependencies in some cases, we'll still have to override them to use `gcc11Stdenv`.

From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dcgm: 3.2.5 -> 3.3.5, etc.
Date: Sat, 16 Mar 2024 00:14:29 +0000
Message-ID: <292459.rc1526982453@nixpkgs.nixlore.dev>
In-Reply-To: <292459.patch.d86fc14f8bb7@nixpkgs.nixlore.dev>
References: <292459@nixpkgs.nixlore.dev> <292459.patch.d86fc14f8bb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292459#discussion_r1526982453
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/dcgm/default.nix b/pkgs/os-specific/linux/dcgm/default.nix
> @@ -15,18 +15,10 @@
> [...]
>  }:
>  let
> -  # Flags copied from DCGM's libevent build script
> -  libevent-nossl = libevent.override { sslSupport = false; };
> -  libevent-nossl-static = libevent-nossl.overrideAttrs (super: {
> -    CFLAGS = "-Wno-cast-function-type -Wno-implicit-fallthrough -fPIC";
> -    CXXFLAGS = "-Wno-cast-function-type -Wno-implicit-fallthrough -fPIC";
> -    configureFlags = super.configureFlags ++ [ "--disable-shared" "--with-pic" ];

These flags not needed anymore?

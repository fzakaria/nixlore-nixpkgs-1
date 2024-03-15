From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dcgm: 3.2.5 -> 3.3.5, etc.
Date: Fri, 15 Mar 2024 23:52:27 +0000
Message-ID: <292459.rc1526971289@nixpkgs.nixlore.dev>
In-Reply-To: <292459.patch.d86fc14f8bb7@nixpkgs.nixlore.dev>
References: <292459@nixpkgs.nixlore.dev> <292459.patch.d86fc14f8bb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292459#discussion_r1526971289
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/dcgm/default.nix b/pkgs/os-specific/linux/dcgm/default.nix
> @@ -116,14 +108,18 @@ in gcc11Stdenv.mkDerivation rec {
> [...]
> -    libevent-nossl-static
> -    yaml-cpp
> +    plog.dev
> +    tclap_1_4
> +
> +    # Dependencies that can be either static or dynamic.
> +    (fmt_9.override { enableShared = !static; }) # DCGM's build uses the static outputs regardless of enableShared
> +    (yaml-cpp.override { inherit static; stdenv = gcc11Stdenv; })

Why do we have to override `stdenv`? If we use `gcc11Stdenv` for `yaml-cpp` but not for the other packages it'll be linked to a different `libc` (when linked dynamically)

EDIT: i.e. the output path will depend on multiple libc's, which is undesirable
EDIT2: OH! I see, you're buildng DCGM using gcc11

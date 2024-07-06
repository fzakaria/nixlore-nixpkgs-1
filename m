From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Sat, 06 Jul 2024 06:05:34 +0000
Message-ID: <307880.rc1667312115@nixpkgs.nixlore.dev>
In-Reply-To: <307880.rc1667257944@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev> <307880.rc1667257944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#discussion_r1667312115
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ld/ld64/meson.build b/pkgs/by-name/ld/ld64/meson.build
> @@ -0,0 +1,248 @@
> [...]
> +    dependencies : [libtapi, openssl, xar],
> +    include_directories : incdirs,
> +    install : true,
> +    link_args : [
> +        '-Wl,-exported_symbol,__mh_execute_header',
> +        '-Wl,-stack_size,0x10000000',
> +        '-Wl,-client_name,ld'
> +    ],

ok. well, they are not matching up. the stack size is off and that listing doesn't seem to list the warnings or the preprocessor definitions, eg `BUILDING_LD=1` and i guess `NDEBUG` is getting handled by the meson flag?

edit: i am not suggesting that the warnings are needed.

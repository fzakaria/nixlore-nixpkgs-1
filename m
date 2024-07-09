From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Tue, 09 Jul 2024 02:59:40 +0000
Message-ID: <307880.rc1669591927@nixpkgs.nixlore.dev>
In-Reply-To: <307880.rc1667585377@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev> <307880.rc1667585377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#discussion_r1669591927
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cc/cctools/meson.build b/pkgs/by-name/cc/cctools/meson.build
> @@ -0,0 +1,606 @@
> [...]
> +    link_with : [libstuff],
> +    sources : ['misc/strip.c']
> +)
> +install_man('man/nmedit.1')
> +
> +otool = executable(
> +    f'@target_prefix@otool',
> +    c_args : ['-DEFI_SUPPORT'],

I need to create a separate libstuff for otool. There’s a bunch of `#ifdef OTOOL` in libstuff and none in otool itself. This also lead me down a rabbit hole where some things try to `dlopen` the system `libxar.dylib` and `libLTO.dylib` from Xcode. I’ll also patch those out. ld64 is trying to `dlopen` `libdtrace.dylib`, so I’ll have to take care of that too.

From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix cross: appstream, wlroots, wlogout
Date: Fri, 19 Apr 2024 08:59:01 +0000
Message-ID: <305241.rc1572060288@nixpkgs.nixlore.dev>
In-Reply-To: <305241.patch.b009ae0d4506@nixpkgs.nixlore.dev>
References: <305241@nixpkgs.nixlore.dev> <305241.patch.b009ae0d4506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305241#discussion_r1572060288
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wlogout/package.nix b/pkgs/by-name/wl/wlogout/package.nix
> @@ -64,6 +64,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    # aarch64-unknown-linux-gnu-gcc ... -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Werror -std=c11 -Wno-unused-parameter -Wno-unused-result -Wno-missing-braces -MD -MQ wlogout.p/main.c.o -MF wlogout.p/main.c.o.d -o wlogout.p/main.c.o -c ../main.c
> +    # ../main.c: In function 'set_fullscreen':
> +    # ../main.c:499:17: error: unused variable 'mon' [-Werror=unused-variable]
> +    # 499 |     GdkMonitor *mon = gdk_display_get_monitor(gdk_display_get_default(), monitor);
> +    #     |                 ^~~
> +    # cc1: all warnings being treated as errors
> +    substituteInPlace meson.build \
> +      --replace-warn "werror=true" "werror=false"

Maybe `env.NIX_CFLAGS_COMPILE= lib.optionalString <some cross situations> "-Werror=unused-variable"`?

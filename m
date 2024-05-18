From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Sat, 18 May 2024 14:37:03 +0000
Message-ID: <294504.rc1605799565@nixpkgs.nixlore.dev>
In-Reply-To: <294504.patch.73cb40366df1@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev> <294504.patch.73cb40366df1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#discussion_r1605799565
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -79,25 +105,32 @@ let
> [...]
> -    env.NIX_CFLAGS_COMPILE = lib.optionalString (olderThan "13") "-I${libxml2.dev}/include/libxml2";
> +    # libpgcommon.a and libpgport.a contain all paths returned by pg_config and are linked
> +    # into all binaries. However, almost no binaries actually use those paths. The following
> +    # flags will remove unused sections from all shared libraries and binaries - including
> +    # those paths. This avoids a lot of circular dependency problems with different outputs,
> +    # and allows splitting them cleanly.
> +    env.CFLAGS = "-fdata-sections -ffunction-sections"
> +      + (if stdenv'.cc.isClang then " -flto" else " -fmerge-constants -Wl,--gc-sections")

Is this covered by LTO already on llvm-binutils or is there a different reason for not using --gc-sections?
Seen that it's causing issues on Darwin, but you can also build with clang on Linux.

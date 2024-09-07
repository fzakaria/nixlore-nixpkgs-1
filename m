From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadps4: init at 0.3.0-unstable-2024-10-13
Date: Sat, 07 Sep 2024 18:38:05 +0000
Message-ID: <340215.rc1748902104@nixpkgs.nixlore.dev>
In-Reply-To: <340215.patch.7a30e57ad207@nixpkgs.nixlore.dev>
References: <340215@nixpkgs.nixlore.dev> <340215.patch.7a30e57ad207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340215#discussion_r1748902104
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shadps4/package.nix b/pkgs/by-name/sh/shadps4/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +  meta = {
> +    description = "Early in development PS4 emulator";
> +    homepage = "https://github.com/shadps4-emu/shadPS4";
> +    changelog = "https://github.com/shadps4-emu/shadPS4/releases/tag/v.${finalAttrs.version}";
> +    license = lib.licenses.gpl2Only;
> +    maintainers = with lib.maintainers; [ ryand56 ];
> +    mainProgram = "shadps4";
> +    platforms = lib.platforms.linux;

On aarch64-linux:
```
In file included from /build/source/src/core/libraries/libc/printf.h:65,
                 from /build/source/src/core/libraries/libc/libc_stdio.h:7,
                 from /build/source/src/core/libraries/libc/libc_stdio.cpp:7:
/build/source/src/core/libraries/libc/va_ctx.h:4:10: fatal error: xmmintrin.h: No such file or directory
    4 | #include <xmmintrin.h>
      |          ^~~~~~~~~~~~~
compilation terminated.
```
So at minimum:
```suggestion
    platforms = lib.intersectLists lib.platforms.linux lib.platforms.x86;
```
Though prolly `lib.platforms.x86_64`, I don't think it'll work on 32-bit x86.

From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Sat, 06 Jul 2024 06:26:49 +0000
Message-ID: <307880.rc1667314942@nixpkgs.nixlore.dev>
In-Reply-To: <307880.rc1667257944@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev> <307880.rc1667257944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#discussion_r1667314942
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

if this is the build we are trying to mimic then maybe?

https://github.com/apple-oss-distributions/ld64/blob/47f477cb721755419018f7530038b272e9d0cdea/ld64.xcodeproj/project.pbxproj#L1235-L1315

that is F933D91D09291AC90083EAC8 in the project.pbxproj. there are lines like:

```
GCC_SYMBOLS_PRIVATE_EXTERN = NO;
CLANG_ENABLE_OBJC_WEAK = YES;
GCC_INLINES_ARE_PRIVATE_EXTERN = NO;
GCC_DYNAMIC_NO_PIC = YES;
```
which i assume map to compiler flags which i don't see in the meson file.

there is also a ld64 in that file which uses different flags `F933D92509291AC90083EAC8`.

perhaps something in the meson file saying which build the flags are coming from so it is easier to map to the provided project.pbxproj.

[edit] maybe it is obvious, but something like `these flags map to the ld release build in project.pbxproj`. the confusing part for me is that there is an `ld` and an `ld64` in project.pbxproj and this package is called `ld64` but using the `ld` flags.

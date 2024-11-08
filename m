From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jwhois: unbreak darwin
Date: Fri, 08 Nov 2024 19:50:00 +0000
Message-ID: <354573.rc1834991296@nixpkgs.nixlore.dev>
In-Reply-To: <354573.rc1834983017@nixpkgs.nixlore.dev>
References: <354573@nixpkgs.nixlore.dev> <354573.rc1834983017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354573#discussion_r1834991296
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/jwhois/default.nix b/pkgs/tools/networking/jwhois/default.nix
> @@ -38,6 +38,8 @@ stdenv.mkDerivation (finalAttrs: {
>    # TODO: this should probably be fixed at a lower level than this?
>    env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-Wno-undef-prefix";

Yes, I tried removing it but it's load bearing 🫠 
This is the full error, but I can't make sense of it:
```
jwhois> make[3]: Entering directory '/private/tmp/nix-build-jwhois-4.0.drv-0/jwhois-4.0/gl'
jwhois> clang -DHAVE_CONFIG_H -I. -I. -I..     -g -O2 -c dummy.c
jwhois> clang -DHAVE_CONFIG_H -I. -I. -I..     -g -O2 -c asnprintf.c
jwhois> clang -DHAVE_CONFIG_H -I. -I. -I..     -g -O2 -c printf-args.c
jwhois> clang -DHAVE_CONFIG_H -I. -I. -I..     -g -O2 -c printf-parse.c
jwhois> clang -DHAVE_CONFIG_H -I. -I. -I..     -g -O2 -c vasnprintf.c
jwhois> In file included from vasnprintf.c:38:
jwhois> In file included from ./stdio.h:30:
jwhois> ///nix/store/4s8z8il6zyq77ixy4b8kfzwsnz90vsrm-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/stdio.h:220:5: error: 'TARGET_OS_IPHONE' is not defined, evaluates to 0 [-Werror,-Wundef-prefix=TARGET_OS_]
jwhois> #if TARGET_OS_IPHONE
```

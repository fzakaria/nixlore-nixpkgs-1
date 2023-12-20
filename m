From: "seanybaggins" <seanybaggins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] harfbuzz: add mingw32 support
Date: Wed, 20 Dec 2023 20:23:22 +0000
Message-ID: <273663.rc1433152109@nixpkgs.nixlore.dev>
In-Reply-To: <273663.rc1431968271@nixpkgs.nixlore.dev>
References: <273663@nixpkgs.nixlore.dev> <273663.rc1431968271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273663#discussion_r1433152109
X-GitHub-Login: seanybaggins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/harfbuzz/default.nix b/pkgs/development/libraries/harfbuzz/default.nix
> @@ -69,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    depsBuildBuild = [
>      pkg-config
> -  ];
> +  ] ++ lib.optionals (stdenv.hostPlatform.isMinGW) [ cmake ];

If you don't have this line. You get this error.
```
error: builder for '/nix/store/mbpymd5afiyibnmyk7m305vv4qka3vzq-harfbuzz-i686-w64-mingw32-7.3.0.drv' failed with exit code 1;
       last 10 log lines:
       > Library m found: YES
       > Found pkg-config: /nix/store/gblj7xj9g8j4fma1y7vi4n9dx5q830m8-i686-w64-mingw32-pkg-config-wrapper-0.29.2/bin/i686-w64-mingw32-pkg-config (0.29.2)
       > Run-time dependency freetype2 found: YES 26.1.20
       > Found CMake: NO
       > Run-time dependency glib-2.0 found: NO (tried pkgconfig and cmake)
       > Looking for a fallback subproject for the dependency glib-2.0
       >
       > meson.build:114:11: ERROR: Automatic wrap-based subproject downloading is disabled
       >
       > A full log can be found at /build/harfbuzz-7.3.0/build/meson-logs/meson-log.txt
       For full logs, run 'nix log /nix/store/mbpymd5afiyibnmyk7m305vv4qka3vzq-harfbuzz-i686-w64-mingw32-7.3.0.drv'.

```

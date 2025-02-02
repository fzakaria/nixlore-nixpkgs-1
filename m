From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] valhalla: 3.4.0 -> 3.5.1
Date: Sun, 02 Feb 2025 14:26:23 +0000
Message-ID: <375449.rc1938504457@nixpkgs.nixlore.dev>
In-Reply-To: <375449.rc1938495771@nixpkgs.nixlore.dev>
References: <375449@nixpkgs.nixlore.dev> <375449.rc1938495771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375449#discussion_r1938504457
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/valhalla/default.nix b/pkgs/development/libraries/valhalla/default.nix
> @@ -59,34 +47,27 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    "-DENABLE_BENCHMARKS=OFF"
> -  ];
> -
> -  env.NIX_CFLAGS_COMPILE = toString [
> -    # Needed for date submodule with GCC 12 https://github.com/HowardHinnant/date/issues/750
> -    "-Wno-error=stringop-overflow"
> +    "-DENABLE_SINGLE_FILES_WERROR=OFF"
> +    "-DPREFER_EXTERNAL_DEPS=ON"

I'm not sure this is significant by any means. Also, from what I understand, nixpkgs authors have created those `lib` helpers to prevent having 4 different ways of providing boolean args to cmake.
Maybe they have other benefits too.
I have been encouraged to use them by more senior committers, so I have been doing so since then.

Of course, if you strongly disagree, I won't block this PR for such a trivial reason and let you go through, not a big deal :)

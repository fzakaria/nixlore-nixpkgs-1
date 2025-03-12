From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lcevcdec: only enable avx2 when supported in hostPlatform: ffmpeg-full: renable lcevcdec
Date: Wed, 12 Mar 2025 19:50:33 +0000
Message-ID: <379413.rc1992196156@nixpkgs.nixlore.dev>
In-Reply-To: <379413.rc1991633339@nixpkgs.nixlore.dev>
References: <379413@nixpkgs.nixlore.dev> <379413.rc1991633339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379413#discussion_r1992196156
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lc/lcevcdec/package.nix b/pkgs/by-name/lc/lcevcdec/package.nix
> @@ -95,6 +105,8 @@ stdenv.mkDerivation (finalAttrs: {
>      (lib.cmakeFeature "VN_SDK_FFMPEG_LIBS_PACKAGE" "")
>      (lib.cmakeBool "VN_SDK_UNIT_TESTS" false)
>      (lib.cmakeBool "VN_SDK_SAMPLE_SOURCE" false)
> +    (lib.cmakeBool "VN_CORE_AVX2" stdenv.hostPlatform.avx2Support)
> +    (lib.cmakeBool "VN_CORE_SSE" stdenv.hostPlatform.avx2Support)

Should also be avx as that is required at runtime, added a comment

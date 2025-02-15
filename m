From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ares: 141 -> 143, switch to CMake build system
Date: Sat, 15 Feb 2025 20:10:57 +0000
Message-ID: <379702.rc1957184057@nixpkgs.nixlore.dev>
In-Reply-To: <379702.patch.01cf1a2ae913@nixpkgs.nixlore.dev>
References: <379702@nixpkgs.nixlore.dev> <379702.patch.01cf1a2ae913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379702#discussion_r1957184057
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/ares/package.nix b/pkgs/by-name/ar/ares/package.nix
> @@ -68,31 +91,48 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    ];
> +  cmakeFlags = [
> +    (lib.cmakeBool "ARES_BUILD_LOCAL" false)
> +    (lib.cmakeBool "ARES_SKIP_DEPS" true)
> +    # Only affects Linux
> +    (lib.cmakeBool "ARES_BUNDLE_SHADERS" false)
> +    # We need to tell CMake where slang-shaders is, because when not using vendored libraries it will only look in a default FHS system path otherwise
> +    (lib.cmakeFeature "CMAKE_PREFIX_PATH" "${finalAttrs.slang-shaders}")

I am a bit confused about why these are put in a separate derivation from the same source tree, only to be copied back during the build of the main derivation, but I suspect there may be a good reason for it.

From: "nadiaholmquist" <nadiaholmquist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ares: 141 -> 143, switch to CMake build system
Date: Sat, 15 Feb 2025 20:28:30 +0000
Message-ID: <379702.rc1957186124@nixpkgs.nixlore.dev>
In-Reply-To: <379702.rc1957184057@nixpkgs.nixlore.dev>
References: <379702@nixpkgs.nixlore.dev> <379702.rc1957184057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379702#discussion_r1957186124
X-GitHub-Login: nadiaholmquist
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

This was to try and avoid having to do even more patching for Darwin support. The [script for finding them](https://github.com/ares-emulator/ares/blob/master/cmake/finders/Findslang_shaders.cmake) only looks in a few specific paths, luckily one of them being in `CMAKE_PREFIX_PATH`, so that seemed like the easiest way to go. On macOS the build system unconditionally copies the shaders to the final app bundle.

On Linux, copying the shaders can be disabled and I chose to do this because of what is probably an upstream buildsystem bug. If you don't disable it the shaders will be under a `shaders_slang` directory in the final installation's `Shaders` directory, which is inconsistent with previous versions thus breaking users' settings, and also not what their build system does for the macOS app bundle. Perhaps moving them after the install phase would be cleaner though?

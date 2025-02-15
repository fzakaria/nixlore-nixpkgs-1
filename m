From: "nadiaholmquist" <nadiaholmquist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ares: 141 -> 143, switch to CMake build system
Date: Sat, 15 Feb 2025 22:14:42 +0000
Message-ID: <379702.rc1957200344@nixpkgs.nixlore.dev>
In-Reply-To: <379702.rc1957184057@nixpkgs.nixlore.dev>
References: <379702@nixpkgs.nixlore.dev> <379702.rc1957184057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379702#discussion_r1957200344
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

Alright, I think what I just commited should be a better solution for the shaders.

As of [this commit](https://github.com/ares-emulator/ares/commit/69795d578a994aea29c5842ca49bfa242491b16e) ares can load the shaders from the default installation path of the slang-shaders project (which on some distros is shared by RetroArch), so we can simply let it install there and ares will find its shaders without any fuss.

For Darwin, I just let CMake not find slang-shaders and install them into the app bundle (the only path ares will look for them as far as I could tell) manually like for Linux.

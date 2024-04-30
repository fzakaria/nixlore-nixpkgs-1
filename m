From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Blender darwin
Date: Tue, 30 Apr 2024 06:31:21 +0000
Message-ID: <307833.rc1584199587@nixpkgs.nixlore.dev>
In-Reply-To: <307833.rc1583929326@nixpkgs.nixlore.dev>
References: <307833@nixpkgs.nixlore.dev> <307833.rc1583929326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307833#discussion_r1584199587
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openimagedenoise/default.nix b/pkgs/development/libraries/openimagedenoise/default.nix
> @@ -23,14 +35,39 @@ stdenv.mkDerivation rec {
> [...]
> +    ''
> +      substituteInPlace devices/metal/CMakeLists.txt \
> +        --replace-fail "AppleClang" "Clang"
> +    ''
> +    + lib.optionalString (appleMetalSupport) ''
> +      substituteInPlace cmake/oidn_metal.cmake \
> +        --replace-fail "xcrun -sdk macosx metal" "${darwin.xcode_14}/Contents/Developer/Toolchains/XcodeDefault.xctoolchain/usr/bin/metal"
> +    '';

It just took me quite some time to figure this out..It would be a shame to just remove it^^
But sure, it isn't testable as is now and I'm fine either way

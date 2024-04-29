From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Blender darwin
Date: Mon, 29 Apr 2024 23:42:53 +0000
Message-ID: <307833.rc1583929326@nixpkgs.nixlore.dev>
In-Reply-To: <307833.patch.2a6e74ce5c1d@nixpkgs.nixlore.dev>
References: <307833@nixpkgs.nixlore.dev> <307833.patch.2a6e74ce5c1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307833#discussion_r1583929326
X-GitHub-Login: amarshall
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

Not sure if there’s any point to having this if we can’t even test it? Or did you test with the previously-mentioned SDK update PR?

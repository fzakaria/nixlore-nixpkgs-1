From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] protobuf: fix protoc used when cross-compiling
Date: Mon, 13 Jan 2025 20:58:44 +0000
Message-ID: <370155.rc1913798562@nixpkgs.nixlore.dev>
In-Reply-To: <370155.rc1913742789@nixpkgs.nixlore.dev>
References: <370155@nixpkgs.nixlore.dev> <370155.rc1913742789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370155#discussion_r1913798562
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/protobuf/generic.nix b/pkgs/development/libraries/protobuf/generic.nix
> @@ -36,10 +36,19 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      substituteInPlace src/google/protobuf/testing/googletest.cc \
> +        --replace-fail 'tmpnam(b)' '"'$TMPDIR'/foo"'
> +    ''
> +    + (lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform) ''
> +      substituteInPlace cmake/protobuf-config.cmake.in \
> +        --replace-quiet 'COMMAND protobuf::protoc' \
> +        'COMMAND ${lib.getExe buildPackages."protobuf_${lib.versions.major version}"}'
> +      substituteInPlace cmake/protobuf-generate.cmake \

Fixed. Build is still running but the patchPhase passed.

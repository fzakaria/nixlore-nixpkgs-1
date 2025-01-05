From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] protobuf: fix protoc used when cross-compiling
Date: Sun, 05 Jan 2025 22:36:01 +0000
Message-ID: <370155.rc1903352534@nixpkgs.nixlore.dev>
In-Reply-To: <370155.rc1903342069@nixpkgs.nixlore.dev>
References: <370155@nixpkgs.nixlore.dev> <370155.rc1903342069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370155#discussion_r1903352534
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/protobuf/generic.nix b/pkgs/development/libraries/protobuf/generic.nix
> @@ -36,10 +36,19 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
> -    substituteInPlace src/google/protobuf/testing/googletest.cc \
> -      --replace 'tmpnam(b)' '"'$TMPDIR'/foo"'
> -  '';
> +  postPatch =
> +    lib.optionalString stdenv.hostPlatform.isDarwin ''
> +      substituteInPlace src/google/protobuf/testing/googletest.cc \
> +        --replace 'tmpnam(b)' '"'$TMPDIR'/foo"'

That call was removed in version 29. I will make it conditional on the version.

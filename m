From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.libffi: match upstream configuration on x86_64-darwin
Date: Wed, 19 Feb 2025 19:34:40 +0000
Message-ID: <383376.rc1962262173@nixpkgs.nixlore.dev>
In-Reply-To: <383376.patch.31d699a4e721@nixpkgs.nixlore.dev>
References: <383376@nixpkgs.nixlore.dev> <383376.patch.31d699a4e721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383376#discussion_r1962262173
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/libffi/package.nix b/pkgs/os-specific/darwin/apple-source-releases/libffi/package.nix
> @@ -70,6 +70,12 @@ mkAppleDerivation (finalAttrs: {
> [...]
>        substitute darwin/include/ffi.h "$dev/include/ffi.h" --replace-fail iosmac macCatalyst
>      ''
> +    # Match Apple’s configuration, which enables the legacy closure API by default on x86_64-darwin
> +    + ''
> +      substituteInPlace "$dev/include/ffitarget.h" \
> +        --replace-fail '#define FFI_CLOSURES 1' '#define FFI_CLOSURES 1
> +      #define FFI_LEGACY_CLOSURE_API ${if stdenv.hostPlatform.isx86_64 then "1" else "0"}'
> +    ''

Perhaps we should just install `darwin/include` wholesale rather than (or in addition to) the upstream headers? It has an `ffitarget.h` that conditionally includes the header for the various supported platforms and sets things appropriately. That way we don’t have to worry about keeping in sync; I’d worry about other differences in the configuration given that we’ve already had to replace one header and patch another.

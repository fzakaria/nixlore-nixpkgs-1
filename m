From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.libffi: match upstream configuration on x86_64-darwin
Date: Thu, 20 Feb 2025 01:14:21 +0000
Message-ID: <383376.rc1962609499@nixpkgs.nixlore.dev>
In-Reply-To: <383376.rc1962262173@nixpkgs.nixlore.dev>
References: <383376@nixpkgs.nixlore.dev> <383376.rc1962262173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383376#discussion_r1962609499
X-GitHub-Login: reckenrode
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

I opted to copy the platform-specific headers into the target config folder created by the `configure` script. That makes sure they’re consistent with the build, and lets the standard install phase handle copying them into place.

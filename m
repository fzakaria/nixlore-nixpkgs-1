From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3: remap Darwin libpython debug paths to reduce closure size
Date: Sat, 12 Dec 2026 03:43:29 +0000
Message-ID: <599884.rc4896670334@nixpkgs.nixlore.dev>
In-Reply-To: <599884.patch.8ea46c68b472@nixpkgs.nixlore.dev>
References: <599884@nixpkgs.nixlore.dev> <599884.patch.8ea46c68b472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599884#discussion_r4896670334
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -597,6 +598,13 @@ stdenv.mkDerivation (finalAttrs: {
>      # Ensure that modern platform features are enabled on Darwin in spite of having no version suffix.
>      sed -E -i -e 's|Darwin/\[12\]\[0-9\]\.\*|Darwin/*|' configure
>    ''
> +  + optionalString remapLibpythonDebugPaths ''
> +    # SDK and wrapper header paths in the LLVM archive retain the toolchain.
> +    export NIX_CFLAGS_COMPILE+=" -fdebug-prefix-map=${stdenv.cc}=/usr/src/clang-wrapper"

This still seems too bespoke. How about: https://github.com/NixOS/nixpkgs/pull/601154 ?

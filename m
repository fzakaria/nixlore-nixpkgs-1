From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Fri, 24 Jan 2025 01:57:11 +0000
Message-ID: <365057.rc1927980309@nixpkgs.nixlore.dev>
In-Reply-To: <365057.r2571279521@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev> <365057.r2571279521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#discussion_r1927980309
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/silgraphite/graphite2.nix b/pkgs/development/libraries/silgraphite/graphite2.nix
> @@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>    buildInputs =
>      [ freetype ]
> -    ++ lib.optional (stdenv.targetPlatform.useLLVM or false) (
> +    ++ lib.optional (stdenv.hostPlatform.rtlib == "compiler-rt" && !stdenv.hostPlatform.isDarwin) (
>        llvmPackages.compiler-rt.override {
>          doFakeLibgcc = true;
>        }

This pattern recurs a fair bit, but it seems like `doFakeLibgcc` should be on by default for `useLLVM` platforms. Could these snippets just be removed?

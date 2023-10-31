From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: NVCC aarch64 intrinsics are unsupported
Date: Tue, 31 Oct 2023 15:07:59 +0000
Message-ID: <264599.rc1377745418@nixpkgs.nixlore.dev>
In-Reply-To: <264599.patch.2b47345ff54b@nixpkgs.nixlore.dev>
References: <264599@nixpkgs.nixlore.dev> <264599.patch.2b47345ff54b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264599#discussion_r1377745418
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
> @@ -96,6 +96,14 @@ stdenv.mkDerivation ({
> [...]
> +         is effectively broken.
> +
> +         See https://forums.developer.nvidia.com/t/nvcc-fails-to-build-with-arm-neon-instructions-cpp-vs-cu/248355/2.
> +      */
> +      ./0001-aarch64-math-vector.h-add-NVCC-include-guard.patch
>      ]
>      ++ lib.optional stdenv.hostPlatform.isMusl ./fix-rpc-types-musl-conflicts.patch
>      ++ lib.optional stdenv.buildPlatform.isDarwin ./darwin-cross-build.patch;

We could also wrap this in `optionals stdenv.isAarch64`, avoiding the rebuild for x86_64-linux. I like the current way more though, it's simpler

From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: change various flags to allow x64 darwin to default to sdk 11.0 when ready
Date: Tue, 02 Jul 2024 22:19:36 +0000
Message-ID: <324155.rc1663227064@nixpkgs.nixlore.dev>
In-Reply-To: <324155.patch.07cba9376f12@nixpkgs.nixlore.dev>
References: <324155@nixpkgs.nixlore.dev> <324155.patch.07cba9376f12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324155#discussion_r1663227064
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/13/default.nix b/pkgs/development/compilers/llvm/13/default.nix
> @@ -236,7 +236,7 @@ in let
>          # https://github.com/NixOS/nixpkgs/pull/194634#issuecomment-1272129132
>          ++ lib.optional (
>            stdenv.targetPlatform.isDarwin
> -            && !stdenv.targetPlatform.isAarch64
> +            && darwin.apple_sdk ? sdk

The LLVM checks can be replaced with `stdenv.targetPlatform.isDarwin && lib.versionOlder stdenv.targetPlatform.darwinSdkVersion "11.0"`. Even when using `overrideSDK` and after the refactor, that version will always match the version of the SDK in use.

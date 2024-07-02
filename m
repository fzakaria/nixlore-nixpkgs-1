From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: change various flags to allow x64 darwin to default to sdk 11.0 when ready
Date: Tue, 02 Jul 2024 22:39:25 +0000
Message-ID: <324155.rc1663241788@nixpkgs.nixlore.dev>
In-Reply-To: <324155.rc1663227064@nixpkgs.nixlore.dev>
References: <324155@nixpkgs.nixlore.dev> <324155.rc1663227064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324155#discussion_r1663241788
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

> most of the llvm checks, like this one, also check for `(lib.versionOlder darwin.apple_sdk.sdk.version "11.0")` which I assume can be dropped when using `lib.versionOlder stdenv.targetPlatform.darwinSdkVersion "11.0"`?

Right. I only commented on this one, but all the identical checks could be replaced in the same way.

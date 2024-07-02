From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: change various flags to allow x64 darwin to default to sdk 11.0 when ready
Date: Tue, 02 Jul 2024 22:23:45 +0000
Message-ID: <324155.rc1663229240@nixpkgs.nixlore.dev>
In-Reply-To: <324155.rc1663227064@nixpkgs.nixlore.dev>
References: <324155@nixpkgs.nixlore.dev> <324155.rc1663227064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324155#discussion_r1663229240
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

Also for what it’s worth, I’m pretty sure this will compile on the 10.12 SDK after the ld64 update. Libsystem pulls the affected header from ld64, which will be considerably newer than the 10.12 SDK. I actually consider that a bug, but there’s no nice way to fix it right now.

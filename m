From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: change various flags to allow x64 darwin to default to sdk 11.0 when ready
Date: Tue, 02 Jul 2024 22:30:43 +0000
Message-ID: <324155.rc1663233321@nixpkgs.nixlore.dev>
In-Reply-To: <324155.patch.07cba9376f12@nixpkgs.nixlore.dev>
References: <324155@nixpkgs.nixlore.dev> <324155.patch.07cba9376f12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324155#discussion_r1663233321
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
> @@ -151,7 +151,7 @@ stdenv.mkDerivation (finalAttrs: {
>    ] ++ lib.optionals stdenv.isDarwin [
>      libedit
>      readline
> -  ] ++ lib.optional (stdenv.isDarwin && !stdenv.isAarch64) (
> +  ] ++ lib.optional (stdenv.isDarwin && apple_sdk ? sdk) (

Is this still necessary? `libproc.h` is included in the 10.12 SDK Libsystem and should be identical to this one.

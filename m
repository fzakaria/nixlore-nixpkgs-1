From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: unpin apple-sdk_11
Date: Sat, 04 Jan 2025 02:19:34 +0000
Message-ID: <370445.rc1902268641@nixpkgs.nixlore.dev>
In-Reply-To: <370445.rc1901985011@nixpkgs.nixlore.dev>
References: <370445@nixpkgs.nixlore.dev> <370445.rc1901985011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370445#discussion_r1902268641
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.23.nix b/pkgs/development/compilers/go/1.23.nix
> @@ -64,7 +63,6 @@ stdenv.mkDerivation (finalAttrs: {
>      ++ lib.optionals (stdenv.hostPlatform.libc == "glibc") [ stdenv.cc.libc.static ];
>  
>    depsTargetTargetPropagated = lib.optionals stdenv.targetPlatform.isDarwin [
> -    apple-sdk_11
>      xcbuild
>    ];

Looks like it was `xcrun`: https://github.com/NixOS/nixpkgs/pull/107937#discussion_r571517437.

https://github.com/NixOS/nixpkgs/pull/370779

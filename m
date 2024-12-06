From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: patch the path to llvm-strip instead of using `/usr/bin/strip` on darwin
Date: Fri, 06 Dec 2024 12:28:07 +0000
Message-ID: <362388.rc1873260794@nixpkgs.nixlore.dev>
In-Reply-To: <362388.patch.464187c4869b@nixpkgs.nixlore.dev>
References: <362388@nixpkgs.nixlore.dev> <362388.patch.464187c4869b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362388#discussion_r1873260794
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -227,6 +227,13 @@ in stdenv.mkDerivation (finalAttrs: {
>  
>      # Useful debugging parameter
>      # export VERBOSE=1
> +  '' + lib.optionalString stdenv.targetPlatform.isDarwin ''

I think this actually needs to be `stdenv.hostPlatform.isDarwin || stdenv.targetPlatform.isDarwin`, because a Darwin rustc targeting Linux would still need this changed too.

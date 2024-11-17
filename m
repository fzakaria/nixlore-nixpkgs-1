From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {libllvm,isl,libiberty,libmpc}: fix references to /usr/bin/uname on native FreeBSD
Date: Sun, 17 Nov 2024 21:16:49 +0000
Message-ID: <356763.rc1845653668@nixpkgs.nixlore.dev>
In-Reply-To: <356763.rc1845603250@nixpkgs.nixlore.dev>
References: <356763@nixpkgs.nixlore.dev> <356763.rc1845603250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356763#discussion_r1845653668
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
> @@ -112,7 +114,13 @@ stdenv.mkDerivation (finalAttrs: {
>      "shadowstack"
>    ];
>  
> -  nativeBuildInputs = [ cmake ]
> +  nativeBuildInputs = [
> +    cmake
> +  ] ++ lib.optionals stdenv.hostPlatform.isLinux [

ah, whoops, that was a mass-rebuild mitigation. One sec

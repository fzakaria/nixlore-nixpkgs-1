From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {libllvm,isl,libiberty,libmpc}: fix references to /usr/bin/uname on native FreeBSD
Date: Sun, 17 Nov 2024 19:42:35 +0000
Message-ID: <356763.rc1845603250@nixpkgs.nixlore.dev>
In-Reply-To: <356763.patch.05dc4b5ac8bb@nixpkgs.nixlore.dev>
References: <356763@nixpkgs.nixlore.dev> <356763.patch.05dc4b5ac8bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356763#discussion_r1845603250
X-GitHub-Login: Ericson2314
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

Do you want this to be conditional like this?

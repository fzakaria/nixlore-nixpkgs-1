From: "danielbarter" <danielbarter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixd: fix cross compiling
Date: Tue, 11 Jun 2024 17:15:05 +0000
Message-ID: <318935.rc1635230699@nixpkgs.nixlore.dev>
In-Reply-To: <318935.rc1635131605@nixpkgs.nixlore.dev>
References: <318935@nixpkgs.nixlore.dev> <318935.rc1635131605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318935#discussion_r1635230699
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/nixd/default.nix b/pkgs/development/tools/language-servers/nixd/default.nix
> @@ -129,6 +129,13 @@ in
>          boost182
>        ];
>  
> +      nativeBuildInputs = [
> +        meson
> +        ninja
> +        pkg-config
> +        llvmPackages.llvm

> They how about adding "cmake" to nativeBuildInputs? Use cmake modules to find llvm then.

This does not make sense. Why would we add cmake as a build time dependency to just tell meson how to find another build time dependency. The only reason `meson` is complaining about `cmake` here is because it failed to find `llvm`, so in desperation it is trying to ask cmake where llvm is. It doesn't actually want cmake, it wants llvm.

besides, even if we added cmake, it still wouldn't work without adding llvm to `nativeBuildInputs` because cmake would give you the wrong llvm wrapper.

adding `llvmPackages.llvm` to `nativeBuildInputs` is the correct solution here.

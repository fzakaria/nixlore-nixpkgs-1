From: "inclyc" <inclyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixd: fix cross compiling
Date: Tue, 11 Jun 2024 17:12:38 +0000
Message-ID: <318935.rc1635228039@nixpkgs.nixlore.dev>
In-Reply-To: <318935.rc1635131605@nixpkgs.nixlore.dev>
References: <318935@nixpkgs.nixlore.dev> <318935.rc1635131605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318935#discussion_r1635228039
X-GitHub-Login: inclyc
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

> meson.build:34:7: ERROR: Dependency lookup for llvm with method 'cmake' failed: CMake binary for machine host machine not found. Giving up.

They how about adding "cmake" to `nativeBuildInputs`? Use cmake modules to find llvm then.

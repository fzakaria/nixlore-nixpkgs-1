From: "inclyc" <inclyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixd: fix cross compiling
Date: Tue, 11 Jun 2024 17:20:51 +0000
Message-ID: <318935.rc1635237403@nixpkgs.nixlore.dev>
In-Reply-To: <318935.rc1635131605@nixpkgs.nixlore.dev>
References: <318935@nixpkgs.nixlore.dev> <318935.rc1635131605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318935#discussion_r1635237403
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

> Why would we add cmake as a build time dependency to just tell meson how to find another build time dependency.

As per my understanding, meson have several ways to find llvm[^meson-llvm]. The first choice is "llvm-config" binary tool, and the second one is the LLVM cmake module. LLVM itself is built from cmake thus it is make sense to add "cmake" to find it. "llvm-config" binary tool is suitable for finding llvm configured with suitable installing prefix and may not suitable for cross-compiling.

[^meson-llvm]: https://mesonbuild.com/Dependencies.html#llvm

> another build time dependency.

I suppose if you have `cmake` in `nativeBuildInputs`, meson will not complain missing llvm as build time dep. LLVM supporting libraries are required as a runtime library, it is *indeed* runtime deps, not a build time dep.

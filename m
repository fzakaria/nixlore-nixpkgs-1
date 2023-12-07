From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vulkan-loader, pkg-config: Fix MinGWW64 Builds
Date: Thu, 07 Dec 2023 11:26:47 +0000
Message-ID: <272607.rc1418811728@nixpkgs.nixlore.dev>
In-Reply-To: <272607.patch.a0efdd21a1c4@nixpkgs.nixlore.dev>
References: <272607@nixpkgs.nixlore.dev> <272607.patch.a0efdd21a1c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272607#discussion_r1418811728
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/pkg-config/default.nix b/pkgs/development/tools/misc/pkg-config/default.nix
> @@ -35,8 +35,12 @@ stdenv.mkDerivation rec {
>           "ac_cv_func_posix_getgrgid_r=yes"
>         ];
>  
> -  # Silence "incompatible integer to pointer conversion passing 'gsize'" when building with Clang.
> -  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-int-conversion";
> +  env.NIX_CFLAGS_COMPILE = builtins.toString (

```suggestion
  env.NIX_CFLAGS_COMPILE = toString (
```

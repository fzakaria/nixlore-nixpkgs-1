From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] postgresql: always build with JIT enabled
Date: Fri, 21 Mar 2025 21:39:59 +0000
Message-ID: <391950.rc2008366744@nixpkgs.nixlore.dev>
In-Reply-To: <391950.patch.9f3bea8dca5d@nixpkgs.nixlore.dev>
References: <391950@nixpkgs.nixlore.dev> <391950.patch.9f3bea8dca5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391950#discussion_r2008366744
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -113,10 +113,8 @@ let
>  
>        dlSuffix = if olderThan "16" then ".so" else stdenv.hostPlatform.extensions.sharedLibrary;
>  
> -      pname = "postgresql";
> -
>        stdenv' =
> -        if jitSupport && !stdenv.cc.isClang then
> +        if !stdenv.cc.isClang then

If we do it this way, i.e. always build with `clang` anyway, we could also remove some GCC conditional for CFLAGS.

We could also keep the gcc path, but it would only be used when cross-compiling or when somebody explicitly sets `jitSupport = false`. Not sure whether we need to support gcc based builds at all going forward.

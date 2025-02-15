From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: fix crossbuilding on Darwin
Date: Sat, 15 Feb 2025 13:13:50 +0000
Message-ID: <381878.rc1957115820@nixpkgs.nixlore.dev>
In-Reply-To: <381878.rc1955754034@nixpkgs.nixlore.dev>
References: <381878@nixpkgs.nixlore.dev> <381878.rc1955754034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381878#discussion_r1957115820
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
> @@ -329,7 +329,7 @@ stdenv.mkDerivation (finalAttrs: {
>    '';
>  
>    # E.g. Mesa uses the build-id as a cache key (see #93946):
> -  LDFLAGS = optionalString (enableSharedLibraries && !stdenv.hostPlatform.isDarwin) "-Wl,--build-id=sha1";
> +  LDFLAGS = optionalString (enableSharedLibraries && !stdenv.hostPlatform.isDarwin && !stdenv.buildPlatform.isDarwin) "-Wl,--build-id=sha1";

It's not something you can currently do in Nixpkgs.  Checking hostPlatform seems right to me, because it's the host linker that needs to support the argument.  Checking the build linker seems like a workaround for not being able to distinguish between build and host flags, which I bet there's a way to do.

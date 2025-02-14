From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: fix crossbuilding on Darwin
Date: Fri, 14 Feb 2025 08:40:55 +0000
Message-ID: <381878.rc1955754034@nixpkgs.nixlore.dev>
In-Reply-To: <381878.patch.54162023c792@nixpkgs.nixlore.dev>
References: <381878@nixpkgs.nixlore.dev> <381878.patch.54162023c792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381878#discussion_r1955754034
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

Is there no way to specify separate link flags for the build and host platforms?  The comment above sounds like it would be suboptimal to produce builds for Linux hosts that didn't use --build-id.

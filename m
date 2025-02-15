From: "brndnmtthws" <brndnmtthws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: fix crossbuilding on Darwin
Date: Sat, 15 Feb 2025 12:54:03 +0000
Message-ID: <381878.rc1957112944@nixpkgs.nixlore.dev>
In-Reply-To: <381878.rc1955754034@nixpkgs.nixlore.dev>
References: <381878@nixpkgs.nixlore.dev> <381878.rc1955754034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381878#discussion_r1957112944
X-GitHub-Login: brndnmtthws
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

I'm not entirely sure, but I think it might make sense to drop the check for `hostPlatform` here. If you're cross-compiling from Linux, it would be fine to include the build flag (i.e., the compiler is being build to run on Linux, but produce binaries for Darwin).

I think you _should_ be able to compile binaries for macOS from Linux, but I haven't tried this yet.

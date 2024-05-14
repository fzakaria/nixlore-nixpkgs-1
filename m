From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vectorscan: 5.4.10.1 -> 5.4.11
Date: Tue, 14 May 2024 18:23:40 +0000
Message-ID: <303207.rc1600471191@nixpkgs.nixlore.dev>
In-Reply-To: <303207.patch.dbaa125957f8@nixpkgs.nixlore.dev>
References: <303207@nixpkgs.nixlore.dev> <303207.patch.dbaa125957f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303207#discussion_r1600471191
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vectorscan/default.nix b/pkgs/development/libraries/vectorscan/default.nix
> @@ -2,39 +2,67 @@
> [...]
> +  # If FAT_RUNTIME is not available, we fall back to building for a single extension based
> +  # on stdenv.hostPlatform.
> +  #
> +  # For generic builds (e.g. x86_64) this can mean using an implementation not optimized for the
> +  # potentially available more modern hardware extensions (e.g. x86_64 with AVX512).
> +  cmakeFlags = [ (if enableShared then "-DBUILD_SHARED_LIBS=ON" else "BUILD_STATIC_LIBS=ON") ]
> +    ++
> +    (if (stdenv.isLinux && (stdenv.isx86_32 || stdenv.isx86_64)) then

Nit: We only have a limited set of hostPlatforms for which this applies; why not simply list them? 

```suggestion
    (if lib.elem stdenv.hostPlatform.system [ "x86_64-linux" "i686-linux" ] then
```

From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lz4: use CMake to build
Date: Sun, 09 Jun 2024 13:02:39 +0000
Message-ID: <318512.rc1632287847@nixpkgs.nixlore.dev>
In-Reply-To: <318512.patch.216e8c8ce764@nixpkgs.nixlore.dev>
References: <318512@nixpkgs.nixlore.dev> <318512.patch.216e8c8ce764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318512#discussion_r1632287847
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/lz4/default.nix b/pkgs/tools/compression/lz4/default.nix
> @@ -22,38 +32,17 @@ stdenv.mkDerivation rec {
> [...]
> -
> -  buildInputs = lib.optional doCheck valgrind;
> -
> -  enableParallelBuilding = true;
> +  cmakeFlags = [
> +    (lib.cmakeBool "BUILD_SHARED_LIBS" enableShared)
> +    (lib.cmakeBool "BUILD_STATIC_LIBS" enableStatic)
> +  ];

I think these aren't needed. By default it builds the shared lib, and `pkgsStatic` adds the cmakeFlag to build the static one
```suggestion
```

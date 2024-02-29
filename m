From: "evanrichter" <evanrichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oneVPL for intel gpus
Date: Thu, 29 Feb 2024 17:33:39 +0000
Message-ID: <264621.rc1507946231@nixpkgs.nixlore.dev>
In-Reply-To: <264621.rc1502576785@nixpkgs.nixlore.dev>
References: <264621@nixpkgs.nixlore.dev> <264621.rc1502576785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264621#discussion_r1507946231
X-GitHub-Login: evanrichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/oneVPL-intel-gpu/package.nix b/pkgs/by-name/on/oneVPL-intel-gpu/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    description = "oneAPI Video Processing Library Intel GPU implementation";
> +    homepage = "https://github.com/oneapi-src/oneVPL-intel-gpu";
> +    changelog = "";
> +    license = [ lib.licenses.mit ];
> +    platforms = lib.platforms.linux;
> +    # CMake adds x86 specific compiler flags in <source>/builder/FindGlobals.cmake
> +    # NOTE: https://github.com/oneapi-src/oneVPL-intel-gpu/issues/303
> +    broken = !stdenv.hostPlatform.isx86;

I did... but the dialect of cmake in that repo is beyond my capability and free time for now

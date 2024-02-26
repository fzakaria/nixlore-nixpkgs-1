From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oneVPL for intel gpus
Date: Mon, 26 Feb 2024 13:00:30 +0000
Message-ID: <264621.rc1502576785@nixpkgs.nixlore.dev>
In-Reply-To: <264621@nixpkgs.nixlore.dev>
References: <264621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264621#discussion_r1502576785
X-GitHub-Login: SuperSandro2000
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

Did you try to just remove the msse4.2 flag?

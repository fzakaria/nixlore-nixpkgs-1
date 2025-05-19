From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libFreeImage: init at 0-unstable-2024-11-28
Date: Mon, 19 May 2025 11:48:23 +0000
Message-ID: <408683.rc2095529818@nixpkgs.nixlore.dev>
In-Reply-To: <408683.patch.d7ef20ce9940@nixpkgs.nixlore.dev>
References: <408683@nixpkgs.nixlore.dev> <408683.patch.d7ef20ce9940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408683#discussion_r2095529818
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libFreeImage/package.nix b/pkgs/by-name/li/libFreeImage/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +  ];
> +
> +  # Disable treating warnings as errors
> +  NIX_CFLAGS_COMPILE = "-Wno-error -Wno-format -Wno-format-security -fpermissive";
> +
> +  cmakeFlags = [
> +    "-DBUILD_SHARED_LIBS=ON"
> +    "-DCMAKE_BUILD_TYPE=Release"

This is the default:

https://github.com/NixOS/nixpkgs/blob/3c5a6442ddbe4829e081b3f2d20222e2a55db92e/pkgs/by-name/cm/cmake/setup-hook.sh#L109

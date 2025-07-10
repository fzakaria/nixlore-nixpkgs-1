From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-wallpaperengine: 0-unstable-2024-11-08 -> 0-unstable-2025-05-17
Date: Thu, 10 Jul 2025 13:42:06 +0000
Message-ID: <422800.rc2197771844@nixpkgs.nixlore.dev>
In-Reply-To: <422800.patch.0e1c45ba203e@nixpkgs.nixlore.dev>
References: <422800@nixpkgs.nixlore.dev> <422800.patch.0e1c45ba203e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422800#discussion_r2197771844
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linux-wallpaperengine/package.nix b/pkgs/by-name/li/linux-wallpaperengine/package.nix
> @@ -2,102 +2,119 @@
> [...]
> +    zlib
>    ];
>  
>    cmakeFlags = [
>      "-DCMAKE_BUILD_TYPE=${cef.buildType}"
>      "-DCEF_ROOT=${cef}"
> -    "-DCMAKE_INSTALL_PREFIX=${placeholder "out"}/app/linux-wallpaperengine"
> +    "-DCMAKE_INSTALL_PREFIX=${placeholder "out"}/share/linux-wallpaperengine"

nit (not blocking): this could use `lib.cmakeBool` and `lib.cmakeFeature`.

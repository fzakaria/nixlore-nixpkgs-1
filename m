From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/72] Minimal set of changes to get FreeBSD stdenv building again
Date: Sun, 17 Mar 2024 09:55:01 +0000
Message-ID: <296581.rc1527460725@nixpkgs.nixlore.dev>
In-Reply-To: <296581.rc1527460076@nixpkgs.nixlore.dev>
References: <296581@nixpkgs.nixlore.dev> <296581.rc1527460076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296581#discussion_r1527460725
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meson/package.nix b/pkgs/by-name/me/meson/package.nix
> @@ -88,8 +93,16 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> +  ] ++ lib.optionals (stdenv.cc.isClang && !stdenv.isDarwin) [
> +    libblocksruntime
> +    llvmPackages.openmp
>    ];
>  
> +  postPatch = lib.optionalString stdenv.hostPlatform.isFreeBSD ''
> +    # This edge case is explicilty part of meson but is wrong for nix
> +    sed -E -i -e s/mesonlib.is_freebsd../False/g mesonbuild/modules/pkgconfig.py

The failure manifests at build time not for meson but for packages using meson. Is that what you meant?

From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/72] Minimal set of changes to get FreeBSD stdenv building again
Date: Sun, 17 Mar 2024 10:42:17 +0000
Message-ID: <296581.rc1527469836@nixpkgs.nixlore.dev>
In-Reply-To: <296581.rc1527460076@nixpkgs.nixlore.dev>
References: <296581@nixpkgs.nixlore.dev> <296581.rc1527460076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296581#discussion_r1527469836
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

Ohhhhh, I understand what you're saying now.

That's fine, sure. I agree with the aim of using a diff file, and I only made it conditional to avoid mass rebuilds on the linux side.

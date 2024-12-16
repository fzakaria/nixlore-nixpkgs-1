From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] makes symlinks for wgpu-native library where odin expects
Date: Mon, 16 Dec 2024 09:13:13 +0000
Message-ID: <365445.rc1886447408@nixpkgs.nixlore.dev>
In-Reply-To: <365445@nixpkgs.nixlore.dev>
References: <365445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365445#discussion_r1886447408
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/od/odin/package.nix b/pkgs/by-name/od/odin/package.nix
> @@ -60,6 +66,11 @@ stdenv.mkDerivation {
>      mkdir -p $out/share
>      cp -r {base,core,vendor,shared} $out/share
>  
> +    ${lib.optionalString useWgpu ''
> +      mkdir $out/share/vendor/wgpu/lib/wgpu-linux-x86_64-release/

This path should not be system specific (adjust it according to `stdenv.hostPlatform`).

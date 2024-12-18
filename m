From: "benbot" <benbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] makes symlinks for wgpu-native library where odin expects
Date: Wed, 18 Dec 2024 17:55:01 +0000
Message-ID: <365445.rc1890631654@nixpkgs.nixlore.dev>
In-Reply-To: <365445@nixpkgs.nixlore.dev>
References: <365445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365445#discussion_r1890631654
X-GitHub-Login: benbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/od/odin/package.nix b/pkgs/by-name/od/odin/package.nix
> @@ -46,36 +56,61 @@ stdenv.mkDerivation {
> [...]
> +      cp odin $out/bin/odin
> +
> +      mkdir -p $out/share
> +      cp -r {base,core,vendor,shared} $out/share
> +
> +      ${lib.optionalString useWgpu ''
> +        mkdir $out/share/vendor/wgpu/lib/wgpu-${wgpuDirSysName}-release/
> +        ln -s ${wgpu-native}/lib/libwgpu_native.so $out/share/vendor/wgpu/lib/wgpu-${wgpuDirSysName}-release/

Oh shoot, looking at it again, I need to change this file for darwin and windows

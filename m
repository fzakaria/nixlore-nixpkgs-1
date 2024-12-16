From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] makes symlinks for wgpu-native library where odin expects
Date: Mon, 16 Dec 2024 09:10:56 +0000
Message-ID: <365445.rc1886444223@nixpkgs.nixlore.dev>
In-Reply-To: <365445@nixpkgs.nixlore.dev>
References: <365445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365445#discussion_r1886444223
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/od/odin/package.nix b/pkgs/by-name/od/odin/package.nix
> @@ -8,10 +8,14 @@
> [...]
>    which,
> +  wgpu-native,
> +  wgpu ? false,
>  }:
>  
>  let
>    inherit (llvmPackages) stdenv;
> +  useWgpu = stdenv.hostPlatform.isLinux && wgpu;

Wgpu support in Odin does not seem to be limitted to Linux.

From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Fri, 24 Jan 2025 02:15:14 +0000
Message-ID: <365057.rc1927992586@nixpkgs.nixlore.dev>
In-Reply-To: <365057.r2571279521@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev> <365057.r2571279521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#discussion_r1927992586
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -122,6 +122,9 @@ let
>        inherit (self.pkgsBuildHost.xorg) lndir;
>      };
>  
> +  cleanToolchain = platform: builtins.removeAttrs platform
> +    [ "toolchain" "cc" "bintools" "linker" "libc" "cxxlib" "unwinderlib" "rtlib" ];

`toolchain` should be dropped here.

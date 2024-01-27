From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rotki: init at 1.31.2
Date: Sat, 27 Jan 2024 17:57:32 +0000
Message-ID: <281781.rc1468543002@nixpkgs.nixlore.dev>
In-Reply-To: <281781.patch.ea417f8d9b92@nixpkgs.nixlore.dev>
References: <281781@nixpkgs.nixlore.dev> <281781.patch.ea417f8d9b92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281781#discussion_r1468543002
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rotki/package.nix b/pkgs/by-name/ro/rotki/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +      url = "https://github.com/rotki/rotki/releases/download/v${version}/rotki-linux_x86_64-v${version}.AppImage";
> +      hash = "sha256-4BMNYsqyr8/yFFoU5zY2ttf4wN4hJc6fF9fpuXIcbQ0=";
> +    };
> +    aarch64-darwin = fetchurl {
> +      url = "https://github.com/rotki/rotki/releases/download/v${version}/rotki-darwin_arm64-v${version}.dmg";
> +      hash = "sha256-R/HG/Nf99clnLOW53mEncxU+sXHlAjXI8Qy2A+Ie/w4=";
> +    };
> +  }.${stdenv.system} or (throw "${pname} ${version}: unsupported system ${stdenv.system}");

Please take a look at `pkgs/tools/admin/ibmcloud-cli/default.nix`, it would be preferable to define the different architecture versions like there.

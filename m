From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains-toolbox: support aarch64-darwin and aarch64-linux
Date: Mon, 09 Dec 2024 00:39:36 +0000
Message-ID: <361800.rc1875123938@nixpkgs.nixlore.dev>
In-Reply-To: <361800.patch.d18b3b6adc8b@nixpkgs.nixlore.dev>
References: <361800@nixpkgs.nixlore.dev> <361800.patch.d18b3b6adc8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361800#discussion_r1875123938
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jetbrains-toolbox/package.nix b/pkgs/by-name/je/jetbrains-toolbox/package.nix
> @@ -8,16 +9,32 @@
> [...]
> +        hash = "sha256-rTGzSmbm7WyKAls6Len2C27JJssGR7vZooy2qq6ZE/o=";
> +        stripRoot = false;
> +      })
> +    else if stdenv.system == "aarch64-darwin" then (
> +      fetchurl {
> +        url = "https://download.jetbrains.com/toolbox/jetbrains-toolbox-${version}-arm64.dmg";
> +        hash = "sha256-x5/Qeg/Ih0JDMvxI+TOk4wg6Y3xNR8x4NVoq8OXvdiE=";
> +      })

Why not include x86 ? It looks like it's the same url minus the arm64 suffix.

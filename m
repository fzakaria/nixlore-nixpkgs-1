From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Initial RK3588 support in nixpkgs
Date: Sat, 02 Mar 2024 10:39:39 +0000
Message-ID: <292667.rc1509943776@nixpkgs.nixlore.dev>
In-Reply-To: <292667.rc1509621072@nixpkgs.nixlore.dev>
References: <292667@nixpkgs.nixlore.dev> <292667.rc1509621072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292667#discussion_r1509943776
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/arm-trusted-firmware/default.nix b/pkgs/misc/arm-trusted-firmware/default.nix
> @@ -28,12 +28,20 @@ let
> [...]
> -      hash = "sha256-CAuftVST9Fje/DWaaoX0K2SfWwlGMaUFG4huuwsTOSU=";
> -    };
> +    # TODO: remove this condition once mainline ATF has support for the rk3588 platform
> +    src = if platform == "rk3588" then (
> +      fetchurl {
> +        url = "https://gitlab.collabora.com/hardware-enablement/rockchip-3588/trusted-firmware-a/-/archive/rk3588/trusted-firmware-a-rk3588.tar.gz?002d8e85ce5f4f06ebc2c2c52b4923a514bfa701";
> +        hash = "sha256-hw/LW5DaXfvlpIpFTMp1T/yok9K4XJyS2btL+BII/UA=";
> +      }

Does https://github.com/NixOS/nixpkgs/pull/292667/commits/c86043fd665093bb9a11fa52aef410536272289f look like what you asked?

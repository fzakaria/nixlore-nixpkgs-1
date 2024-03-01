From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Initial RK3588 support in nixpkgs
Date: Fri, 01 Mar 2024 22:09:58 +0000
Message-ID: <292667.rc1509621072@nixpkgs.nixlore.dev>
In-Reply-To: <292667.patch.070737c9b76b@nixpkgs.nixlore.dev>
References: <292667@nixpkgs.nixlore.dev> <292667.patch.070737c9b76b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292667#discussion_r1509621072
X-GitHub-Login: samueldr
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

 - Use `fetchFromGitLab`, which can also work with other instances than gitlab dot com.
 - Remove the `if` condition and pass `src` down where you define `armTrustedFirmwareRK3588`

The extra args given to `buildArmTrustedFirmware` allows overriding the default args.

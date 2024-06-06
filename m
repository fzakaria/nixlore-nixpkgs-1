From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kvdo: build is broken on kernel < 5.17
Date: Thu, 06 Jun 2024 17:34:56 +0000
Message-ID: <317084.rc1629963498@nixpkgs.nixlore.dev>
In-Reply-To: <317084.patch.265f31677e28@nixpkgs.nixlore.dev>
References: <317084@nixpkgs.nixlore.dev> <317084.patch.265f31677e28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317084#discussion_r1629963498
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kvdo/default.nix b/pkgs/os-specific/linux/kvdo/default.nix
> @@ -30,6 +30,6 @@ stdenv.mkDerivation rec {
>      homepage = "https://github.com/dm-vdo/kvdo";
>      description = "A pair of kernel modules which provide pools of deduplicated and/or compressed block storage";
>      platforms = platforms.linux;
> -    broken = kernel.kernelOlder "5.15";
> +    broken = kernel.kernelOlder "5.17";

Could probably also add a `kernelNewer`, but I'm not sure for which release.

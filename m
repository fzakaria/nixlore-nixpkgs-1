From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nvidia: add nvidia_dc_565 drivers
Date: Tue, 10 Dec 2024 20:06:47 +0000
Message-ID: <363367.rc1878758515@nixpkgs.nixlore.dev>
In-Reply-To: <363367.patch.843f154ff160@nixpkgs.nixlore.dev>
References: <363367@nixpkgs.nixlore.dev> <363367.patch.843f154ff160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363367#discussion_r1878758515
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
> @@ -111,6 +115,19 @@ rec {
>      patches = [ rcu_patch ];
>    };
>  
> +  dc_565 = generic rec {
> +    version = "565.57.01";
> +    url = "https://developer.download.nvidia.com/compute/nvidia-driver/redist/nvidia_driver/linux-x86_64/nvidia_driver-linux-x86_64-${version}-archive.tar.xz";

Is there a reason you're using the cuda archive driver, rather than the official runfile?

https://docs.nvidia.com/datacenter/tesla/drivers/releases.json lists a driver for `565.57.01`

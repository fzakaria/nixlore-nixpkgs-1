From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nvidia: add nvidia_dc_565 drivers
Date: Tue, 17 Dec 2024 20:24:29 +0000
Message-ID: <363367.rc1889169637@nixpkgs.nixlore.dev>
In-Reply-To: <363367.patch.843f154ff160@nixpkgs.nixlore.dev>
References: <363367@nixpkgs.nixlore.dev> <363367.patch.843f154ff160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363367#discussion_r1889169637
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -296,7 +296,7 @@ in
>                message = "You cannot configure both X11 and Data Center drivers at the same time.";
>              }
>              {
> -              assertion = cfg.open != null;
> +              assertion = cfg.open != null || cfg.datacenter.enable;

This will unconditionally cause an error if `hardware.nvidia.datacenter.enable` is `true`. That can't be the intended effect.

From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: interim fix for open driver's nvidia-uvm softdep
Date: Tue, 13 Aug 2024 10:10:55 +0000
Message-ID: <334340.rc1715038554@nixpkgs.nixlore.dev>
In-Reply-To: <334340.rc1715027201@nixpkgs.nixlore.dev>
References: <334340@nixpkgs.nixlore.dev> <334340.rc1715027201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334340#discussion_r1715038554
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -576,6 +576,8 @@ in
>                "nvidia"
>                "nvidia_modeset"
>                "nvidia_drm"
> +              # See https://github.com/NixOS/nixpkgs/issues/334180
> +              (lib.optionalString cfg.open "nvidia_uvm")
>              ];

You're right, I'll change it in a bit.

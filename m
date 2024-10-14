From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-container-toolkit: add "nvidia" to services.xserver.videoDrivers
Date: Mon, 14 Oct 2024 19:55:55 +0000
Message-ID: <344174.rc1800004437@nixpkgs.nixlore.dev>
In-Reply-To: <344174.patch.0d3c3735e577@nixpkgs.nixlore.dev>
References: <344174@nixpkgs.nixlore.dev> <344174.patch.0d3c3735e577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344174#discussion_r1800004437
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix b/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
> @@ -77,50 +77,63 @@
> [...]
> +             containerPath = "/usr/local/nvidia/lib"; }
> +           { hostPath = "${lib.getLib nvidia-driver}/lib";
> +             containerPath = "/usr/local/nvidia/lib64"; }])
> +      ]);
> +    };
> +
> +    services.xserver.videoDrivers = lib.mkIf
> +      (!config.hardware.nvidia.datacenter.enable) [ "nvidia" ];

I don't think services.xserver.videoDrivers feature any deduplication logic so a user specifying a driver explicitly would likely end up with `videoDrivers = [ "nvidia" "nvidia" ]`. Should make any difference to the symlink farms though

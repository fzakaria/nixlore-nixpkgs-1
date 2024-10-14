From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-container-toolkit: add "nvidia" to services.xserver.videoDrivers
Date: Mon, 14 Oct 2024 19:57:46 +0000
Message-ID: <344174.rc1800005937@nixpkgs.nixlore.dev>
In-Reply-To: <344174.patch.0d3c3735e577@nixpkgs.nixlore.dev>
References: <344174@nixpkgs.nixlore.dev> <344174.patch.0d3c3735e577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344174#discussion_r1800005937
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix b/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
> @@ -77,50 +77,63 @@
> [...]
> +        (config.virtualisation.docker.rootless.enable &&
> +         (lib.versionAtLeast config.virtualisation.docker.package.version "25")) {
> +           features.cdi = true;
> +         };
> +    };
> +
> +    hardware = {
> +      graphics.enable = lib.mkIf (!config.hardware.nvidia.datacenter.enable) true;

I think this one should be enabled regardless? So as to generate `/run/opengl-driver/lib`

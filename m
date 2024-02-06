From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NixOS: Add support for CDI
Date: Tue, 06 Feb 2024 21:22:17 +0000
Message-ID: <284507.rc1480555069@nixpkgs.nixlore.dev>
In-Reply-To: <284507.rc1479122163@nixpkgs.nixlore.dev>
References: <284507@nixpkgs.nixlore.dev> <284507.rc1479122163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284507#discussion_r1480555069
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker.nix b/nixos/modules/virtualisation/docker.nix
> @@ -170,8 +170,9 @@ in
>          "net.ipv4.conf.all.forwarding" = mkOverride 98 true;
>          "net.ipv4.conf.default.forwarding" = mkOverride 98 true;
>        };
> -      environment.systemPackages = [ cfg.package ]
> -        ++ optional cfg.enableNvidia pkgs.nvidia-docker;
> +      environment.systemPackages = [ cfg.package ];
> +      hardware.nvidia-container-toolkit.enable = lib.mkIf
> +        (cfg.enableNvidia && cfg.package.supports-cdi) true;

That would be an orthogonal issue. This change we are discussing is just so that users cannot disable `hardware.nvidia-container-toolkit` if they use `enableNvidia = true` either on docker, podman or singularity.

What you mention about static/dynamic check I think would be a nice improvement, but I would not add that complexity on the first iteration of the implementation. As the spec mentions, if that happens, the dynamic configuration will be prioritized, and everything will work fine.

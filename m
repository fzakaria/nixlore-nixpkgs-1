From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NixOS: Add support for CDI
Date: Tue, 06 Feb 2024 21:47:32 +0000
Message-ID: <284507.rc1480577650@nixpkgs.nixlore.dev>
In-Reply-To: <284507.rc1479122163@nixpkgs.nixlore.dev>
References: <284507@nixpkgs.nixlore.dev> <284507.rc1479122163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284507#discussion_r1480577650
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

Yes, you are completely right. The naming is not optimal, I was just trying to not break user NixOS configurations. As of today, we have `virtualisation.podman.enableNvidia` and `virtualisation.docker.enableNvidia`.

This adds the runtime wrappers, but with the CDI introduction, my plan was to not break user configurations, so they don't have to change anything, and this will behind the scenes, generate the right CDI configuration for them, and they can just do `docker run --device=...` or `podman run --device=...`.

I think we can have better names, but I was prioritizing continuity, just connecting that to CDI instead of runtime wrappers, now that runtimes support CDI themselves.

Also, I don't know the deprecation rules for NixOS options if we are going down that route.

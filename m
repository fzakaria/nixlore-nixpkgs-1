From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NixOS: Add support for CDI
Date: Tue, 06 Feb 2024 13:56:38 +0000
Message-ID: <284507.rc1479847117@nixpkgs.nixlore.dev>
In-Reply-To: <284507.rc1479122163@nixpkgs.nixlore.dev>
References: <284507@nixpkgs.nixlore.dev> <284507.rc1479122163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284507#discussion_r1479847117
X-GitHub-Login: SomeoneSerge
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

Aj, so I suppose this should be instead checking for whether there's a definition for a particular "vendor" in the `virtualisation.cdi`? (because it could be static instead of dynamic)

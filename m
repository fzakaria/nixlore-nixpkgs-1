From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NixOS: Add support for CDI
Date: Tue, 06 Feb 2024 21:41:09 +0000
Message-ID: <284507.rc1480572116@nixpkgs.nixlore.dev>
In-Reply-To: <284507.rc1479122163@nixpkgs.nixlore.dev>
References: <284507@nixpkgs.nixlore.dev> <284507.rc1479122163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284507#discussion_r1480572116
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

I find it confusing that `enableNvidia` must correspond to the dynamic configuration. Maybe we should rename the option? Sorry, you're clearly more aware of the context and I'm probably asking questions that should seem dumb, but I find it important to come to an understanding before we merge

From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/send: init
Date: Tue, 29 Oct 2024 02:24:26 +0000
Message-ID: <351255.rc1819988977@nixpkgs.nixlore.dev>
In-Reply-To: <351255.patch.c9086d88376e@nixpkgs.nixlore.dev>
References: <351255@nixpkgs.nixlore.dev> <351255.patch.c9086d88376e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351255#discussion_r1819988977
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/send.nix b/nixos/modules/services/web-servers/send.nix
> @@ -0,0 +1,228 @@
> [...]
> +    ];
> +
> +    networking.firewall.allowedTCPPorts = lib.optional cfg.openFirewall cfg.port;
> +
> +    services.redis = lib.optionalAttrs cfg.redis.createLocally {
> +      servers."${cfg.redis.name}" = {
> +        enable = true;
> +        bind = "localhost";

Please use a Unix socket by default.

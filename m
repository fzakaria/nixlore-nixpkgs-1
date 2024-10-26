From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/send: init
Date: Sat, 26 Oct 2024 04:25:32 +0000
Message-ID: <351255.rc1817683705@nixpkgs.nixlore.dev>
In-Reply-To: <351255.patch.c9086d88376e@nixpkgs.nixlore.dev>
References: <351255@nixpkgs.nixlore.dev> <351255.patch.c9086d88376e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351255#discussion_r1817683705
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/send.nix b/nixos/modules/services/web-servers/send.nix
> @@ -0,0 +1,219 @@
> [...]
> +        assertion = cfg.redis.createLocally -> cfg.redis.host == "localhost";
> +        message = "the redis host must be localhost if services.send.redis.createLocally is set to true";
> +      }
> +    ];
> +
> +    networking.firewall.allowedTCPPorts = lib.optional cfg.openFirewall cfg.port;
> +
> +    users.users.send = lib.optionalAttrs (cfg.user == null) {

Is it possible to use `dynamicUser` instead ?

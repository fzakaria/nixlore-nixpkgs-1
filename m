From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/netmaker: init alongside it's dependencies
Date: Mon, 29 Jan 2024 14:10:43 +0000
Message-ID: <283768.rc1469648318@nixpkgs.nixlore.dev>
In-Reply-To: <283768.rc1469576487@nixpkgs.nixlore.dev>
References: <283768@nixpkgs.nixlore.dev> <283768.rc1469576487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283768#discussion_r1469648318
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netmaker/netmaker.nix b/nixos/modules/services/networking/netmaker/netmaker.nix
> @@ -0,0 +1,787 @@
> [...]
> +        envFile.user.config
> +        envFile.user.secrets
> +        (lib.mkAfter cfg.environment)
> +      ];
> +
> +      services.netmaker.config = {
> +        server.apiconn = "${cfg.api.domain}:443";
> +        server.apihost = cfg.api.domain;

yeah, but makes it a lot harder to track down where the non-NixOS configuration starts and how it maps to the Netmaker configuration. How about something like this?

```
services.netmaker.config = {
	server = {
		....
	};
};
```

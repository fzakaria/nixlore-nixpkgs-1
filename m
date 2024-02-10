From: "dudeofawesome" <dudeofawesome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scrutiny-collector: init at 0.7.2
Date: Sat, 10 Feb 2024 19:07:37 +0000
Message-ID: <287582.rc1485217339@nixpkgs.nixlore.dev>
In-Reply-To: <287582.rc1485122488@nixpkgs.nixlore.dev>
References: <287582@nixpkgs.nixlore.dev> <287582.rc1485122488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287582#discussion_r1485217339
X-GitHub-Login: dudeofawesome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/scrutiny-collector.nix b/nixos/modules/services/monitoring/scrutiny-collector.nix
> @@ -0,0 +1,123 @@
> [...]
> +              (if cfg.api-endpoint != null then "--api-endpoint ${cfg.api-endpoint}" else null)
> +              (if cfg.log-file != null then "--log-file ${cfg.log-file}" else null)
> +              (if cfg.debug then "--debug" else null)
> +              (if cfg.host-id != null then "--host-id ${cfg.host-id}" else null)
> +            ] [
> +              (lib.filter (arg: arg != null))
> +              (lib.concatStringsSep " ")
> +            ];

Oh, that's pretty neat. How would the debug flag be handled? It shouldn't be present if cfg.debug is false. 

Edit: looked at the docs. Looks like it drops `false` flags. Very cool.

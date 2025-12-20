From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dawarich: init at 0.37.3, nixos/dawarich: init
Date: Sat, 20 Dec 2025 18:31:55 +0000
Message-ID: <423867.rc2637265230@nixpkgs.nixlore.dev>
In-Reply-To: <423867.rc2633083230@nixpkgs.nixlore.dev>
References: <423867@nixpkgs.nixlore.dev> <423867.rc2633083230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423867#discussion_r2637265230
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dawarich.nix b/nixos/modules/services/web-apps/dawarich.nix
> @@ -0,0 +1,693 @@
> [...]
> +          default = config.services.redis.servers.dawarich.unixSocket;
> +          defaultText = lib.literalExpression "config.services.redis.servers.dawarich.unixSocket";
> +        };
> +
> +        port = lib.mkOption {
> +          description = "The port of the redis server Dawarich will connect to.";
> +          type = lib.types.port;
> +          default = 0;

From the [`services.redis.servers.<name>.port`](https://search.nixos.org/options?channel=25.11&show=services.redis.servers.%3Cname%3E.port&query=services.redis+port) option

> The TCP port to accept connections. If port 0 is specified Redis will not listen on a TCP socket.

I've updated the description to make it clearer

From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/alist: init
Date: Mon, 24 Mar 2025 03:35:46 +0000
Message-ID: <355716.rc2009410253@nixpkgs.nixlore.dev>
In-Reply-To: <355716.rc2009244487@nixpkgs.nixlore.dev>
References: <355716@nixpkgs.nixlore.dev> <355716.rc2009244487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355716#discussion_r2009410253
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/alist.nix b/nixos/modules/services/web-apps/alist.nix
> @@ -0,0 +1,302 @@
> [...]
> +                default = "alist_";
> +                description = "Database table name prefix.";
> +              };
> +              ssl_mode = lib.mkOption {
> +                type = lib.types.nullOr lib.types.str;
> +                default = null;
> +                description = ''
> +                  To control the encryption options during the SSL handshake.

This option is placed under the "database" property set and is used to control whether the connection to the database uses SSL. The upstream doesn't provide a detailed explanation for it, but each database has its own relevant documentation. For example, PostgreSQL: https://www.postgresql.org/docs/current/ssl-tcp.html.

From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ente: init modules
Date: Mon, 08 Sep 2025 14:40:13 +0000
Message-ID: <406847.rc2330467901@nixpkgs.nixlore.dev>
In-Reply-To: <406847.rc2330392984@nixpkgs.nixlore.dev>
References: <406847@nixpkgs.nixlore.dev> <406847.rc2330392984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406847#discussion_r2330467901
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/ente.nix b/nixos/modules/services/web-apps/ente.nix
> @@ -0,0 +1,362 @@
> [...]
> +          }
> +        ];
> +        ensureDatabases = [ "ente" ];
> +      };
> +
> +      services.ente.web.domains.api = mkIf cfgWeb.enable cfgApi.domain;
> +      services.ente.api.settings = {
> +        log-file = mkDefault "";

This causes logs to be written to stdout/err which then of course end up in the journal.

From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ente: init modules
Date: Mon, 08 Sep 2025 17:13:50 +0000
Message-ID: <406847.rc2330860052@nixpkgs.nixlore.dev>
In-Reply-To: <406847.rc2330392984@nixpkgs.nixlore.dev>
References: <406847@nixpkgs.nixlore.dev> <406847.rc2330392984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406847#discussion_r2330860052
X-GitHub-Login: h7x4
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

It would be nice if you could add this as a comment. It's not very obvious looking at it.

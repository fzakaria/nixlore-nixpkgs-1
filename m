From: "nicegamer7" <nicegamer7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ente: init modules
Date: Sun, 06 Jul 2025 00:14:41 +0000
Message-ID: <406847.rc2187855309@nixpkgs.nixlore.dev>
In-Reply-To: <406847.patch.84d7ec6875a4@nixpkgs.nixlore.dev>
References: <406847@nixpkgs.nixlore.dev> <406847.patch.84d7ec6875a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406847#discussion_r2187855309
X-GitHub-Login: nicegamer7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/ente.nix b/nixos/modules/services/web-apps/ente.nix
> @@ -0,0 +1,362 @@
> [...]
> +            name = "ente";
> +            ensureDBOwnership = true;
> +          }
> +        ];
> +        ensureDatabases = [ "ente" ];
> +      };
> +
> +      services.ente.web.domains.api = mkIf cfgWeb.enable cfgApi.domain;

Might want to put this in a `mkDefault`, I don't really envision somebody wanting to change this, but it's technically possible. Feel free to dismiss this though.

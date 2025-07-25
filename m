From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ente: init modules
Date: Fri, 25 Jul 2025 06:43:05 +0000
Message-ID: <406847.rc2230285082@nixpkgs.nixlore.dev>
In-Reply-To: <406847.rc2187855309@nixpkgs.nixlore.dev>
References: <406847@nixpkgs.nixlore.dev> <406847.rc2187855309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406847#discussion_r2230285082
X-GitHub-Login: oddlama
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

I'd like to force users to use mkForce here if they want to override it. These two values should always be in sync

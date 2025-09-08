From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ente: init modules
Date: Mon, 08 Sep 2025 17:12:57 +0000
Message-ID: <406847.rc2330858256@nixpkgs.nixlore.dev>
In-Reply-To: <406847.patch.84d7ec6875a4@nixpkgs.nixlore.dev>
References: <406847@nixpkgs.nixlore.dev> <406847.patch.84d7ec6875a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406847#discussion_r2330858256
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/ente.nix b/nixos/modules/services/web-apps/ente.nix
> @@ -0,0 +1,362 @@
> [...]
> +        };
> +        groups = mkIf (cfgApi.group == defaultGroup) { ${defaultGroup} = { }; };
> +      };
> +
> +      services.nginx = mkIf cfgApi.nginx.enable {
> +        enable = true;
> +        upstreams.museum = {
> +          servers."localhost:8080" = { };

Is there no way to configure the port of museum? It seems like it could be problematic to some people, since 8080 is commonly used as a development port. Alternatively, like a unix socket or something?

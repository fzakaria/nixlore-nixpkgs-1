From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ente: init modules
Date: Wed, 10 Sep 2025 14:33:38 +0000
Message-ID: <406847.rc2336980592@nixpkgs.nixlore.dev>
In-Reply-To: <406847.rc2330858256@nixpkgs.nixlore.dev>
References: <406847@nixpkgs.nixlore.dev> <406847.rc2330858256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406847#discussion_r2336980592
X-GitHub-Login: jfly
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

If the patch applies cleanly, I'd say pull the patch!

From: "nicegamer7" <nicegamer7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ente: init modules
Date: Wed, 10 Sep 2025 13:59:58 +0000
Message-ID: <406847.rc2336867556@nixpkgs.nixlore.dev>
In-Reply-To: <406847.rc2330858256@nixpkgs.nixlore.dev>
References: <406847@nixpkgs.nixlore.dev> <406847.rc2330858256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406847#discussion_r2336867556
X-GitHub-Login: nicegamer7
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

This was fixed a couple hours ago. Do we want to wait for a new release of museum, or just add this later in a different PR?

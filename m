From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ente: init modules
Date: Tue, 09 Sep 2025 13:43:41 +0000
Message-ID: <406847.rc2333685645@nixpkgs.nixlore.dev>
In-Reply-To: <406847.rc2330858256@nixpkgs.nixlore.dev>
References: <406847@nixpkgs.nixlore.dev> <406847.rc2330858256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406847#discussion_r2333685645
X-GitHub-Login: iedame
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

This is a longstanding issue with the upstream project, so users need to be aware of it. Hopefully, this will be addressed in the future, but for now, it's a known limitation.

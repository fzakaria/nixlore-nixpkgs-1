From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/lasuite-docs: init
Date: Sat, 26 Apr 2025 01:31:55 +0000
Message-ID: <401798.rc2061098358@nixpkgs.nixlore.dev>
In-Reply-To: <401798.patch.f3120f071074@nixpkgs.nixlore.dev>
References: <401798@nixpkgs.nixlore.dev> <401798.patch.f3120f071074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401798#discussion_r2061098358
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lasuite-docs.nix b/nixos/modules/services/web-apps/lasuite-docs.nix
> @@ -0,0 +1,473 @@
> [...]
> +
> +        ${cfg.collaborationServer.package}/bin/docs-collaboration-server
> +      '';
> +
> +      environment = {
> +        PORT = toString cfg.collaborationServer.port;
> +        COLLABORATION_BACKEND_BASE_URL = "https://${cfg.domain}";
> +      } // cfg.collaborationServer.config;

These settings are not discoverable and should go as options into `services.lasuite-docs.collaborationServer.settings`.

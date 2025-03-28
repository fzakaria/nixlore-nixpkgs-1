From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgrest: init module
Date: Fri, 28 Mar 2025 20:59:37 +0000
Message-ID: <394041.rc2019372220@nixpkgs.nixlore.dev>
In-Reply-To: <394041.patch.064432a51969@nixpkgs.nixlore.dev>
References: <394041@nixpkgs.nixlore.dev> <394041.patch.064432a51969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394041#discussion_r2019372220
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgrest.nix b/nixos/modules/services/databases/postgrest.nix
> @@ -0,0 +1,258 @@
> [...]
> +
> +    warnings =
> +      if cfg.settings.admin-server-port != null && cfg.settings.server-host != "127.0.0.1" then
> +        [
> +          "The PostgREST admin server is potentially listening on a public host. This may expose sensitive information via the `/config` endpoint."
> +        ]
> +      else
> +        [ ];

nit: this could be shortened with lib.optional

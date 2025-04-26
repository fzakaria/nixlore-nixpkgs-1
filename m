From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/lasuite-docs: init
Date: Sat, 26 Apr 2025 01:01:26 +0000
Message-ID: <401798.rc2061087805@nixpkgs.nixlore.dev>
In-Reply-To: <401798.patch.f3120f071074@nixpkgs.nixlore.dev>
References: <401798@nixpkgs.nixlore.dev> <401798.patch.f3120f071074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401798#discussion_r2061087805
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lasuite-docs.nix b/nixos/modules/services/web-apps/lasuite-docs.nix
> @@ -0,0 +1,473 @@
> [...]
> +      cfg.oidc.clientSecretPath != null
> +    ) "export OIDC_RP_CLIENT_SECRET=$(cat ${cfg.oidc.clientSecretPath})"}
> +    ${optionalString (
> +      cfg.collaborationServer.serverSecretPath != null
> +    ) "export COLLABORATION_SERVER_SECRET=$(cat ${cfg.collaborationServer.serverSecretPath})"}
> +    ${optionalString (
> +      cfg.collaborationServer.yproviderApiKeyPath != null
> +    ) "export Y_PROVIDER_API_KEY=$(cat ${cfg.collaborationServer.yproviderApiKeyPath})"}

I wonder if we can ask upstream to support `_FILE` environment variables? It would make this much cleaner and more structured as we could use an `Environment` attrset.

From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/linkwarden: init module, linkwarden: init at 2.13.0
Date: Sun, 05 Oct 2025 16:54:26 +0000
Message-ID: <347353.rc2404569281@nixpkgs.nixlore.dev>
In-Reply-To: <347353.patch.0bf693cb0fb9@nixpkgs.nixlore.dev>
References: <347353@nixpkgs.nixlore.dev> <347353.patch.0bf693cb0fb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347353#discussion_r2404569281
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/linkwarden.nix b/nixos/modules/services/web-apps/linkwarden.nix
> @@ -0,0 +1,295 @@
> [...]
> +      ensureUsers = mkIf cfg.database.createDB [
> +        {
> +          name = cfg.database.user;
> +          ensureDBOwnership = true;
> +          ensureClauses.login = true;
> +        }
> +      ];
> +    };

It doesn't make much sense to me why this would be two options. Is there any case where the downstream user would want to enable postgres through linkwarden, but not have it create a database? Couldn't `createDB` just imply that postgres would be enabled?

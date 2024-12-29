From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/linkwarden: init module, linkwarden: init at 2.13.0
Date: Sun, 29 Dec 2024 13:25:16 +0000
Message-ID: <347353.rc1899131276@nixpkgs.nixlore.dev>
In-Reply-To: <347353.rc1899100415@nixpkgs.nixlore.dev>
References: <347353@nixpkgs.nixlore.dev> <347353.rc1899100415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347353#discussion_r1899131276
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/linkwarden.nix b/nixos/modules/services/web-apps/linkwarden.nix
> @@ -0,0 +1,224 @@
> [...]
> +        "network-online.target"
> +      ] ++ lib.optionals cfg.database.enable [ "postgresql.service" ];
> +      after = [
> +        "network-online.target"
> +      ] ++ lib.optionals cfg.database.enable [ "postgresql.service" ];
> +      wantedBy = [ "multi-user.target" ];
> +      environment = cfg.environment // {
> +        # Required, otherwise chome dumps core

done

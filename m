From: "jhol" <jhol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/linkwarden: init module, linkwarden: init at 2.13.0
Date: Sun, 01 Jun 2025 21:45:27 +0000
Message-ID: <347353.rc2119628803@nixpkgs.nixlore.dev>
In-Reply-To: <347353.patch.0bf693cb0fb9@nixpkgs.nixlore.dev>
References: <347353@nixpkgs.nixlore.dev> <347353.patch.0bf693cb0fb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347353#discussion_r2119628803
X-GitHub-Login: jhol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/linkwarden.nix b/nixos/modules/services/web-apps/linkwarden.nix
> @@ -0,0 +1,224 @@
> [...]
> +
> +    services.linkwarden.environment = {
> +      LINKWARDEN_HOST = cfg.host;
> +      LINKWARDEN_PORT = toString cfg.port;
> +      LINKWARDEN_CACHE_DIR = cfg.cacheLocation;
> +      STORAGE_FOLDER = cfg.storageLocation;
> +      NEXT_PUBLIC_DISABLE_REGISTRATION = mkIf (!cfg.enableRegistration) "true";
> +      DATABASE_URL = mkIf isPostgresUnixSocket "postgresql://${lib.strings.escapeURL cfg.database.user}@localhost/${lib.strings.escapeURL cfg.database.name}?host=${cfg.database.host}";

I don't think the postgres IP socket case works, because there's no way to set `DATABASE_URL`: https://docs.linkwarden.app/self-hosting/installation

If the module-user does want to use `DATABASE_URL` and an IP socket connect, I don't see the password can be set from a secrets file.

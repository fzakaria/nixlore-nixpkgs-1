From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Implement runtime-substitution JSON format
Date: Mon, 04 Mar 2024 09:37:11 +0000
Message-ID: <293034.rc1510869285@nixpkgs.nixlore.dev>
In-Reply-To: <293034.patch.6ebacf82d254@nixpkgs.nixlore.dev>
References: <293034@nixpkgs.nixlore.dev> <293034.patch.6ebacf82d254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293034#discussion_r1510869285
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/hedgedoc.nix b/nixos/modules/services/web-apps/hedgedoc.nix
> @@ -30,6 +30,20 @@ in
> [...]
> +      removed in favour of a more robust secret injection mechanism.
> +
> +      You can now use systemd credentials or define settings to be loaded from files at runtime as follows:
> +      ```
> +      systemd.services.hedgedoc.serviceConfig.LoadCredential = "oauth-client-secret:/run/secrets/hedgedoc-oauth-client-secret";
> +      services.hedgedoc.settings.oauth2.clientSecret = lib.stringFromSystemdCredential "oauth-client-secret";
> +      services.hedgedoc.settings.db.password = lib.stringFromRuntimeFile "/run/secrets/hedgedoc-db-password";
> +      ```

I don't think this will be rendered as markdown in the cli when rebuilding.

From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dawarich: init at 0.37.3, nixos/dawarich: init
Date: Wed, 24 Sep 2025 12:14:33 +0000
Message-ID: <423867.rc2375585199@nixpkgs.nixlore.dev>
In-Reply-To: <423867.patch.b0cb5d3e8f52@nixpkgs.nixlore.dev>
References: <423867@nixpkgs.nixlore.dev> <423867.patch.b0cb5d3e8f52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423867#discussion_r2375585199
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dawarich.nix b/nixos/modules/services/web-apps/dawarich.nix
> @@ -0,0 +1,744 @@
> [...]
> +  // lib.optionalAttrs (cfg.database.passwordFile != null) {
> +    DATABASE_PASSWORD = cfg.database.passwordFile;
> +  }
> +  // lib.optionalAttrs (cfg.smtp.passwordFile != null) {
> +    SMTP_PASSWORD = cfg.smtp.passwordFile;
> +  };
> +  loadCredentialsIntoEnv = lib.concatStringsSep "\n" (
> +    lib.mapAttrsToList (name: _: ''export ${name}="$(systemd-creds cat ${name})"'') credentials

`concatMapAttrsStringSep`

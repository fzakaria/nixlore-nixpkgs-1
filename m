From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] drupal: init at 11.1.7, nixos/drupal: init
Date: Sun, 18 May 2025 05:36:19 +0000
Message-ID: <407034.rc2094376847@nixpkgs.nixlore.dev>
In-Reply-To: <407034.patch.223d142ea085@nixpkgs.nixlore.dev>
References: <407034@nixpkgs.nixlore.dev> <407034.patch.223d142ea085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407034#discussion_r2094376847
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/drupal.nix b/nixos/modules/services/web-apps/drupal.nix
> @@ -0,0 +1,476 @@
> [...]
> +        ln -s ${cfg.filesDir} $out/share/php/drupal/sites/default/files
> +        ln -s ${cfg.stateDir}/sites/default/settings.php $out/share/php/drupal/sites/default/settings.php
> +        ln -s ${cfg.modulesDir} $out/share/php/drupal/modules
> +        ln -s ${cfg.themesDir} $out/share/php/drupal/themes
> +
> +        runHook postInstall
> +      '';
> +    });

I'm wondering if it wouldn't be better to "override" the existing `cfg.package's` `installPhase` using a `postInstall` hook, instead of creating a new one here. WDYT ?

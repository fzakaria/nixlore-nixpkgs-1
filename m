From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] drupal: init at 11.1.7, nixos/drupal: init
Date: Mon, 02 Jun 2025 20:36:06 +0000
Message-ID: <407034.rc2122106093@nixpkgs.nixlore.dev>
In-Reply-To: <407034.rc2094376847@nixpkgs.nixlore.dev>
References: <407034@nixpkgs.nixlore.dev> <407034.rc2094376847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407034#discussion_r2122106093
X-GitHub-Login: OulipianSummer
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

OK, I've done a little TLC on this branch. I've synced the branch with master, resolved a merge conflict, and implemented a postInstall hook that handles the symlinks. Users can override this as needed in their own installs. Does this seem like the appropriate change to you?

``` nix
      postInstallPhase = ''
        ln -s ${cfg.filesDir} $out/share/php/drupal/sites/default/files
        ln -s ${cfg.stateDir}/sites/default/settings.php $out/share/php/drupal/sites/default/settings.php
        ln -s ${cfg.modulesDir} $out/share/php/drupal/modules
        ln -s ${cfg.themesDir} $out/share/php/drupal/themes
      '';
```

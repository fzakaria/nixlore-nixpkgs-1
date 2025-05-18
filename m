From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] drupal: init at 11.1.7, nixos/drupal: init
Date: Sun, 18 May 2025 17:21:56 +0000
Message-ID: <407034.rc2094582433@nixpkgs.nixlore.dev>
In-Reply-To: <407034.rc2094376847@nixpkgs.nixlore.dev>
References: <407034@nixpkgs.nixlore.dev> <407034.rc2094376847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407034#discussion_r2094582433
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

I think that's a good idea, so we preserve any install scripts the user might want to run. Though I worry about postInstall colliding with that work and then not working poperly (though I guess that's more of an end user issue). If you think its a good call, we shoud probably do it. I'm out of town right now, but I can address this when I get back next month.

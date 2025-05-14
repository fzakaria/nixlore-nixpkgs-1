From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] drupal: init at 11.1.7, nixos/drupal: init
Date: Wed, 14 May 2025 19:30:07 +0000
Message-ID: <407034.rc2089601280@nixpkgs.nixlore.dev>
In-Reply-To: <407034.rc2089176767@nixpkgs.nixlore.dev>
References: <407034@nixpkgs.nixlore.dev> <407034.rc2089176767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407034#discussion_r2089601280
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/drupal.nix b/nixos/modules/services/web-apps/drupal.nix
> @@ -0,0 +1,466 @@
> [...]
> +  cfg = config.services.drupal;
> +  eachSite = cfg.sites;
> +  user = "drupal";
> +  webserver = config.services.${cfg.webserver};
> +
> +  pkg =
> +    hostName: cfg:
> +    pkgs.stdenv.mkDerivation rec {

Thanks for the information on this. I wasn't aware of the move away from rec in favor of finalAttrs. I've updated the services package definition to include the new finalAttrs variable and it seems to work the same as before.

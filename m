From: "fsagbuya" <fsagbuya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Flarum: fix installation and client interface issues
Date: Wed, 04 Sep 2024 09:00:09 +0000
Message-ID: <339202.rc1743346063@nixpkgs.nixlore.dev>
In-Reply-To: <339202.rc1741744245@nixpkgs.nixlore.dev>
References: <339202@nixpkgs.nixlore.dev> <339202.rc1741744245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339202#discussion_r1743346063
X-GitHub-Login: fsagbuya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/flarum.nix b/nixos/modules/services/web-apps/flarum.nix
> @@ -194,8 +201,7 @@ in {
>          cp -f ${cfg.package}/share/php/flarum/{extend.php,site.php,flarum} .
>          ln -sf ${cfg.package}/share/php/flarum/vendor .
>          ln -sf ${cfg.package}/share/php/flarum/public/index.php public/
> -        chmod a+x . public
> -        chmod +x site.php extend.php flarum
> +        chmod 775 -R ${cfg.stateDir}

Applied `homeMode = "755"` only.

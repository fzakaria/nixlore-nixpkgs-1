From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rundeck: init
Date: Mon, 18 May 2026 10:43:15 +0000
Message-ID: <375846.rc3258232709@nixpkgs.nixlore.dev>
In-Reply-To: <375846.rc3258230744@nixpkgs.nixlore.dev>
References: <375846@nixpkgs.nixlore.dev> <375846.rc3258230744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375846#discussion_r3258232709
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/rundeck.nix b/nixos/modules/services/web-apps/rundeck.nix
> @@ -0,0 +1,653 @@
> [...]
> +                else if cfg.database.type == "postgresql" then
> +                  "org.postgresql.Driver"
> +                else
> +                  "org.mariadb.jdbc.Driver";
> +              "dataSource.username" = cfg.database.username;
> +              "dataSource.password" =
> +                if cfg.database.passwordFile != null then
> +                  "$(cat ${cfg.database.passwordFile})"

If not, consider using systemd's environment file options instead

From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] oncall: init at 2.1.7; nixos/oncall: init
Date: Thu, 10 Apr 2025 17:59:07 +0000
Message-ID: <388723.rc2037975580@nixpkgs.nixlore.dev>
In-Reply-To: <388723.rc2031887940@nixpkgs.nixlore.dev>
References: <388723@nixpkgs.nixlore.dev> <388723.rc2031887940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388723#discussion_r2037975580
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/oncall.nix b/nixos/modules/services/web-apps/oncall.nix
> @@ -0,0 +1,186 @@
> [...]
> +      enable = lib.mkDefault true;
> +      virtualHosts."${cfg.settings.oncall_host}".locations = {
> +        "/".extraConfig = "uwsgi_pass unix://${config.services.uwsgi.runDir}/oncall.sock;";
> +      };
> +      proxyTimeout = lib.mkDefault "120s";
> +    };
> +
> +    services.mysql = lib.mkIf cfg.database.createLocally {

Looks like there is no offical mention on Postgresql support https://github.com/linkedin/oncall/issues/249

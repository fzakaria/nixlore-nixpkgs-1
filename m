From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanboard: init at 1.2.42
Date: Mon, 02 Dec 2024 19:25:36 +0000
Message-ID: <357229.rc1866489490@nixpkgs.nixlore.dev>
In-Reply-To: <357229.patch.5401412c3a1e@nixpkgs.nixlore.dev>
References: <357229@nixpkgs.nixlore.dev> <357229.patch.5401412c3a1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357229#discussion_r1866489490
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/kanboard.nix b/nixos/modules/services/web-apps/kanboard.nix
> @@ -0,0 +1,158 @@
> [...]
> +            add_header X-Permitted-Cross-Domain-Policies none;
> +            add_header Referrer-Policy no-referrer;
> +            access_log off;
> +          '';
> +          extraConfig = ''
> +            try_files $uri /index.php;
> +          '';
> +        })

```suggestion
        {
          root = "${cfg.package}/share/kanboard";
          locations."/".extraConfig = ''
            rewrite ^ /index.php;
          '';
          locations."~ \\.php$".extraConfig = ''
            fastcgi_split_path_info ^(.+\.php)(/.+)$;
            fastcgi_pass unix:${config.services.phpfpm.pools.kanboard.socket};
            include ${config.services.nginx.package}/conf/fastcgi.conf;
            include ${config.services.nginx.package}/conf/fastcgi_params;
          '';
          locations."~ \\.(js|css|ttf|woff2?|png|jpe?g|svg)$".extraConfig = ''
            add_header Cache-Control "public, max-age=15778463";
            add_header X-Content-Type-Options nosniff;
            add_header X-XSS-Protection "1; mode=block";
            add_header X-Robots-Tag none;
            add_header X-Download-Options noopen;
            add_header X-Permitted-Cross-Domain-Policies none;
            add_header Referrer-Policy no-referrer;
            access_log off;
          '';
          extraConfig = ''
            try_files $uri /index.php;
          '';
        }
```
These values will already be overwritten/merged by anything in cfg.settings due to `mkMerge`

From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] weblate: init at 5.6.2, add module
Date: Tue, 30 Jul 2024 21:52:05 +0000
Message-ID: <325541.rc1697644923@nixpkgs.nixlore.dev>
In-Reply-To: <325541.rc1695185961@nixpkgs.nixlore.dev>
References: <325541@nixpkgs.nixlore.dev> <325541.rc1695185961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325541#discussion_r1697644923
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/weblate.nix b/nixos/modules/services/web-apps/weblate.nix
> @@ -0,0 +1,421 @@
> [...]
> +              python3 = python;
> +            };
> +            jsonConfig = pkgs.writeText "uwsgi.json" (builtins.toJSON uwsgiConfig);
> +          in
> +          "${uwsgi}/bin/uwsgi --json ${jsonConfig}";
> +        Restart = "on-failure";
> +        KillSignal = "SIGTERM";
> +        WorkingDirectory = finalPackage;

[Upstreams docs](https://docs.weblate.org/en/latest/admin/install.html#uwsgi) seem to tie uwsgi to Ngnix and gunicorn to Apache, even though it obviously seems to run in different combinations. For now I think I'd rather follow upstreams setup recommendations with Nginx/uwsgi as closely, to be confident in the configuration.

I had my struggles with uwsgi, but didn't notice any problems recently.

From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] weblate: init at 5.6.2, add module
Date: Mon, 29 Jul 2024 13:04:14 +0000
Message-ID: <325541.rc1695185961@nixpkgs.nixlore.dev>
In-Reply-To: <325541.patch.d96e77704c06@nixpkgs.nixlore.dev>
References: <325541@nixpkgs.nixlore.dev> <325541.patch.d96e77704c06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325541#discussion_r1695185961
X-GitHub-Login: Radvendii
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

I ran into a problem with uwsgi, that you've clearly been able to resolve. But when I did I switched to `gunicorn`, and it simplified a bunch of the code (a few sections like `uwsgiConfig` disappeared). I don't really understand the differences or pros/cons between them, but I thought I would offer the suggestion for your discretion.

```suggestion
        ExecStart = let
          gunicorn = pkgs.python3Packages.gunicorn;
        in "${gunicorn}/bin/gunicorn --access-logfile - --error-logfile - --log-level debug --preload -- wsgi:application";
        Restart = "on-failure";
        ExecReload = "/bin/kill -s HUP $MAINPID";
        WorkingDirectory = dataDir;
```

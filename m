From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] weblate: init at 5.6.2, add module
Date: Tue, 06 Aug 2024 15:11:56 +0000
Message-ID: <325541.rc1705715341@nixpkgs.nixlore.dev>
In-Reply-To: <325541.rc1695185961@nixpkgs.nixlore.dev>
References: <325541@nixpkgs.nixlore.dev> <325541.rc1695185961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325541#discussion_r1705715341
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

I think that comes from `weblate/wsgi.py` in the weblate repository. You just have to set the `WorkingDirectory` appropriately. Not sure if that's still `dataDir` or if it would be `${finalPackage}/${python.sitePackages}/weblate/`

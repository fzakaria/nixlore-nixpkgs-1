From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] weblate: init at 5.6.2, add module
Date: Tue, 06 Aug 2024 10:28:48 +0000
Message-ID: <325541.rc1705299699@nixpkgs.nixlore.dev>
In-Reply-To: <325541.rc1695185961@nixpkgs.nixlore.dev>
References: <325541@nixpkgs.nixlore.dev> <325541.rc1695185961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325541#discussion_r1705299699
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

I'm reconsidering using unicorn. Could you share your full code with me? I think the snippet doesn't contain how you expose the `uwsgi` module to gunicorn.

From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] weblate: init at 5.6.2, add module
Date: Tue, 30 Jul 2024 21:54:46 +0000
Message-ID: <325541.rc1697646900@nixpkgs.nixlore.dev>
In-Reply-To: <325541.rc1695212396@nixpkgs.nixlore.dev>
References: <325541@nixpkgs.nixlore.dev> <325541.rc1695212396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325541#discussion_r1697646900
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/weblate/package.nix b/pkgs/by-name/we/weblate/package.nix
> @@ -0,0 +1,193 @@
> [...]
> +        disabledTests = (old.disabledTests or [ ]) ++ [ "test_invalid_inputs" ];
> +      });
> +      celery = prev.celery.overridePythonAttrs (old: {
> +        dependencies = old.dependencies ++ prev.celery.optional-dependencies.redis;
> +      });
> +      python-redis-lock = prev.python-redis-lock.overridePythonAttrs (old: {
> +        dependencies = old.dependencies ++ prev.python-redis-lock.optional-dependencies.django;
> +      });

python-redis-lock actually uses `optional-dependencies` since https://github.com/NixOS/nixpkgs/pull/325600, which is more consistent.

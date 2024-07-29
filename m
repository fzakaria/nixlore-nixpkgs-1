From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] weblate: init at 5.6.2, add module
Date: Mon, 29 Jul 2024 13:15:07 +0000
Message-ID: <325541.rc1695212396@nixpkgs.nixlore.dev>
In-Reply-To: <325541.patch.bdc0e7deaa69@nixpkgs.nixlore.dev>
References: <325541@nixpkgs.nixlore.dev> <325541.patch.bdc0e7deaa69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325541#discussion_r1695212396
X-GitHub-Login: Radvendii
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

```suggestion
      python-redis-lock = prev.python-redis-lock.override { withDjango = true };
```

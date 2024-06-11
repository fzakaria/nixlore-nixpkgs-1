From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.mozilla-django-oidc: init at 4.0.1; peering-manager: add oidc support
Date: Tue, 11 Jun 2024 18:53:15 +0000
Message-ID: <278982.rc1635343561@nixpkgs.nixlore.dev>
In-Reply-To: <278982.patch.526eb4b3f735@nixpkgs.nixlore.dev>
References: <278982@nixpkgs.nixlore.dev> <278982.patch.526eb4b3f735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278982#discussion_r1635343561
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mozilla-django-oidc/default.nix b/pkgs/development/python-modules/mozilla-django-oidc/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  checkPhase = ''
> +    runHook preCheck
> +
> +    (
> +    export PYTHONPATH=.:$PYTHONPATH
> +    export DJANGO_SETTINGS_MODULE=tests.settings
> +    django-admin test
> +    )

```suggestion
    export PYTHONPATH=.:$PYTHONPATH
    export DJANGO_SETTINGS_MODULE=tests.settings
    django-admin test
```
we don't need to worry about leaking those envs and subshells might mask exit codes if used incorrectly

or we just set the envs for this command

```suggestion
    PYTHONPATH=.:$PYTHONPATH DJANGO_SETTINGS_MODULE=tests.settings django-admin test
```

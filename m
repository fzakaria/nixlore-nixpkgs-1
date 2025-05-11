From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.django-lasuite: init at 0.0.9
Date: Sun, 11 May 2025 14:06:24 +0000
Message-ID: <401770.rc2083533714@nixpkgs.nixlore.dev>
In-Reply-To: <401770.patch.a1b841ad9318@nixpkgs.nixlore.dev>
References: <401770@nixpkgs.nixlore.dev> <401770.patch.a1b841ad9318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401770#discussion_r2083533714
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-lasuite/default.nix b/pkgs/development/python-modules/django-lasuite/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +    dev = [
> +      factory-boy
> +      pytest
> +      pytest-django
> +      responses
> +      ruff
> +    ];
> +  };

```suggestion
  optional-dependencies = {
    dev = [
      factory-boy
      pytest
      pytest-django
      responses
      ruff
    ];
  };
```

- build is probably nothing that any other package would reuse and it is outdated as well
- dev dependencies can just selectively be moved into `nativeCheckInputs` instead
- pytest is redundant with pytestCheckHook
- I doubt that ruff is needed for running the tests

From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.django-lasuite: init at 0.0.9
Date: Wed, 21 May 2025 16:51:54 +0000
Message-ID: <401770.rc2100759230@nixpkgs.nixlore.dev>
In-Reply-To: <401770.patch.a1b841ad9318@nixpkgs.nixlore.dev>
References: <401770@nixpkgs.nixlore.dev> <401770.patch.a1b841ad9318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401770#discussion_r2100759230
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-lasuite/default.nix b/pkgs/development/python-modules/django-lasuite/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +  meta = {
> +    description = "The common library for La Suite Django projects and Proconnected Django projects";
> +    homepage = "https://github.com/suitenumerique/django-lasuite";
> +    changelog = "https://github.com/suitenumerique/django-lasuite/blob/${src.tag}/CHANGELOG.md";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ soyouzpanda ];
> +    broken = lib.versionOlder django.version "5";

```suggestion
    broken = lib.versionOlder django.version "5.2";
```

Or else we'll run into trouble with the `InMemoryFileNode`.

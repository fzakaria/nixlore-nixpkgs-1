From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glitchtip: 4.2.10 -> 5.0.1
Date: Thu, 12 Jun 2025 09:48:24 +0000
Message-ID: <409813.rc2142226066@nixpkgs.nixlore.dev>
In-Reply-To: <409813.rc2141522496@nixpkgs.nixlore.dev>
References: <409813@nixpkgs.nixlore.dev> <409813.rc2141522496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409813#discussion_r2142226066
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-postgres-partition/default.nix b/pkgs/development/python-modules/django-postgres-partition/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    pname = "django_postgres_partition";
> +    hash = "sha256-KUrgnfUXWyRerW4dqtVZO9bu5jHYnHcVOIg97w695RU=";
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  dependencies = [
> +    django_5_2

Ok, could you explain why please? This module needs django>=5.2, so should we just use `django` here and add it to `pythonRelaxDeps`? I haven't tested this but I'm not sure this actually works when someone tries to use this module without manually overriding django to 5.2.

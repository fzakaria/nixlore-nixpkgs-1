From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glitchtip: 4.2.10 -> 5.0.1
Date: Thu, 12 Jun 2025 15:14:42 +0000
Message-ID: <409813.rc2143030803@nixpkgs.nixlore.dev>
In-Reply-To: <409813.rc2141522496@nixpkgs.nixlore.dev>
References: <409813@nixpkgs.nixlore.dev> <409813.rc2141522496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409813#discussion_r2143030803
X-GitHub-Login: dotlambda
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

A Python environment can only contain a single version of django. Thus `packageOverrides` has to be used.
I'm fixing this in #416022.

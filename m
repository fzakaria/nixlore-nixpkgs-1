From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.mozilla-django-oidc: init at 4.0.1; peering-manager: add oidc support
Date: Thu, 06 Jun 2024 13:09:38 +0000
Message-ID: <278982.rc1629507698@nixpkgs.nixlore.dev>
In-Reply-To: <278982.rc1628906723@nixpkgs.nixlore.dev>
References: <278982@nixpkgs.nixlore.dev> <278982.rc1628906723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278982#discussion_r1629507698
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mozilla-django-oidc/default.nix b/pkgs/development/python-modules/mozilla-django-oidc/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  dependencies = [
> +    django
> +    josepy
> +    requests
> +    cryptography
> +  ];
> +
> +  pythonImportsCheck = [

I will try, I avoided it because I think it's a lot of work and I never did something like this before. I guess I also have to package https://github.com/peritus/bumpversion and https://github.com/readthedocs/readthedocs-sphinx-search then because it's a requirement for the tests, right? (Currently trying if it also works without them...). I'd like to avoid packageing a 5 year old thing that is not longer supported and has been replace, but seams to be required still for these tests.

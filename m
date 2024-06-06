From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.mozilla-django-oidc: init at 4.0.1; peering-manager: add oidc support
Date: Thu, 06 Jun 2024 12:51:28 +0000
Message-ID: <278982.rc1629481953@nixpkgs.nixlore.dev>
In-Reply-To: <278982.rc1628906723@nixpkgs.nixlore.dev>
References: <278982@nixpkgs.nixlore.dev> <278982.rc1628906723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278982#discussion_r1629481953
X-GitHub-Login: yu-re-ka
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

Exactly the docs you linked say that imports check is a last resort solution, while running the unit tests of the package is preferred. The docs also describe how to run the unit tests with pytest, although you might run into some difficulties if it wants to test against a live oidc server etc.
I suggest you try getting the unit tests to work as described by the docs you linked and then report back.

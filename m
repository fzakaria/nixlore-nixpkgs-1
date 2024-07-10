From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-redis-lock: fix tests for django support
Date: Wed, 10 Jul 2024 10:47:29 +0000
Message-ID: <325600.rc1672050683@nixpkgs.nixlore.dev>
In-Reply-To: <325600.rc1672038588@nixpkgs.nixlore.dev>
References: <325600@nixpkgs.nixlore.dev> <325600.rc1672038588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325600#discussion_r1672050683
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-redis-lock/default.nix b/pkgs/development/python-modules/python-redis-lock/default.nix
> @@ -12,16 +12,18 @@
> [...]
>    django-redis,
>  }:
>  
> -buildPythonPackage rec {
> +let
>    pname = "python-redis-lock";
>    version = "4.0.0";
> +  optional-dependencies.django = [ django-redis ];

I wanted to avoid using `rec` here. Is `optional-dependencies` supposed to be inside `passthru` or is it just an attribute? I see it used differently.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-allauth: compile `.mo` files
Date: Wed, 15 May 2024 13:25:21 +0000
Message-ID: <306553.rc1601646424@nixpkgs.nixlore.dev>
In-Reply-To: <306553.patch.a96fbdc763bf@nixpkgs.nixlore.dev>
References: <306553@nixpkgs.nixlore.dev> <306553.patch.a96fbdc763bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306553#discussion_r1601646424
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-allauth/default.nix b/pkgs/development/python-modules/django-allauth/default.nix
> @@ -52,6 +56,8 @@ buildPythonPackage rec {
>      requests-oauthlib
>    ] ++ pyjwt.optional-dependencies.crypto;
>  
> +  preBuild = "python -m django compilemessages";

This should use python.interpreter to work for pypy etc

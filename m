From: "sephii" <sephii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.django-rest-registration: fix build
Date: Thu, 28 Nov 2024 07:46:46 +0000
Message-ID: <359565.rc1861657042@nixpkgs.nixlore.dev>
In-Reply-To: <359565.patch.0419cb537e6e@nixpkgs.nixlore.dev>
References: <359565@nixpkgs.nixlore.dev> <359565.patch.0419cb537e6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359565#discussion_r1861657042
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-rest-registration/default.nix b/pkgs/development/python-modules/django-rest-registration/default.nix
> @@ -7,23 +7,28 @@
> [...]
> +    repo = "django-rest-registration";
>      rev = "refs/tags/v${version}";
>      hash = "sha256-EaS1qN7GpfPPeSLwwQdVWSRO2dv0DG5LD7vnXckz4Bg=";
>    };
>  
> -  propagatedBuildInputs = [
> +  dependencies = [
> +    jwt

This library is only used in tests, please move it to `checkInputs`.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] paperless-ngx: 2.12.1 -> 2.13.2 -> 2.13.4
Date: Wed, 30 Oct 2024 00:22:10 +0000
Message-ID: <352231.rc1821688279@nixpkgs.nixlore.dev>
In-Reply-To: <352231.patch.45bb433c54e3@nixpkgs.nixlore.dev>
References: <352231@nixpkgs.nixlore.dev> <352231.patch.45bb433c54e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352231#discussion_r1821688279
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperless-ngx/default.nix b/pkgs/applications/office/paperless-ngx/default.nix
> @@ -40,6 +40,31 @@ let
> [...]
> +        # fails with: TypeError: 'class Meta' got invalid attribute(s): index_together
> +        # probably because of django_5 but it is the latest version available and used like that in paperless-ngx
> +        doCheck = false;
> +      });
> +
> +      # fails to build
> +      # TODO: drop when removed from pytest-django
> +      pytest-django = prev.pytest-django.override { pytest-xdist = null; };

#352235 but can be merged before or after, doesn't matter

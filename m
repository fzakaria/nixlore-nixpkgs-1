From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wagtail: relax django-taggit dependency
Date: Tue, 19 Dec 2023 12:50:36 +0000
Message-ID: <275356.rc1431363434@nixpkgs.nixlore.dev>
In-Reply-To: <275356.patch.6425843adacf@nixpkgs.nixlore.dev>
References: <275356@nixpkgs.nixlore.dev> <275356.patch.6425843adacf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275356#discussion_r1431363434
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wagtail/default.nix b/pkgs/development/python-modules/wagtail/default.nix
> @@ -37,7 +37,8 @@ buildPythonPackage rec {
>    postPatch = ''
>      substituteInPlace setup.py \
>        --replace "beautifulsoup4>=4.8,<4.12" "beautifulsoup4>=4.8" \
> -      --replace "draftjs_exporter>=2.1.5,<3.0" "draftjs_exporter>=2.1.5,<6.0"
> +      --replace "draftjs_exporter>=2.1.5,<3.0" "draftjs_exporter>=2.1.5,<6.0" \
> +      --replace "django-taggit>=2.0,<5.0" "django-taggit>=2.0,<5.1"

Just replace it with 6.0. we don't want to fix this when 5.1 is out

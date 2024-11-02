From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.easy-thumbnails: 2.8.5 -> 2.10.0
Date: Sat, 02 Nov 2024 15:35:36 +0000
Message-ID: <352059.rc1826589761@nixpkgs.nixlore.dev>
In-Reply-To: <352059.patch.ffa28b938f68@nixpkgs.nixlore.dev>
References: <352059@nixpkgs.nixlore.dev> <352059.patch.ffa28b938f68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352059#discussion_r1826589761
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/easy-thumbnails/default.nix b/pkgs/development/python-modules/easy-thumbnails/default.nix
> @@ -7,37 +7,55 @@
> [...]
> +    pytest-django
>    ];
>  
> -  # Tests require a Django instance which is setup
> -  doCheck = false;
> +  checkInputs = [ testfixtures ];
> +
> +  env.DJANGO_SETTINGS_MODULE = "easy_thumbnails.tests.settings";

It is preferable to do this in `preCheck`, as for some Django projects this affects the build.

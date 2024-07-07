From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] calibre-web: 0.6.21 -> 0.6.22
Date: Sun, 07 Jul 2024 13:32:01 +0000
Message-ID: <325264.rc1667695578@nixpkgs.nixlore.dev>
In-Reply-To: <325264.patch.40a7c18eb354@nixpkgs.nixlore.dev>
References: <325264@nixpkgs.nixlore.dev> <325264.patch.40a7c18eb354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325264#discussion_r1667695578
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/calibre-web/package.nix b/pkgs/by-name/ca/calibre-web/package.nix
> @@ -54,36 +60,23 @@ python.pkgs.buildPythonApplication rec {
> [...]
>      mv cps.py src/calibreweb/__init__.py
>      mv cps src/calibreweb
> 
> -    sed -i "/backports_abc/d" setup.cfg
> -
>      substituteInPlace setup.cfg \
> -      --replace "cps = calibreweb:main" "calibre-web = calibreweb:main" \
> -      --replace "APScheduler>=3.6.3,<3.10.0" "APScheduler>=3.6.3" \

These were already silently failing. I initially updated them to `replace-fail` and fixed the versions, but in testing it seems we don't need them at all.

From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Nix docs: remove `with lib;` from example code
Date: Wed, 06 Mar 2024 17:16:26 +0000
Message-ID: <293767.rc1514876947@nixpkgs.nixlore.dev>
In-Reply-To: <293767.rc1514661595@nixpkgs.nixlore.dev>
References: <293767@nixpkgs.nixlore.dev> <293767.rc1514661595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293767#discussion_r1514876947
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -130,12 +130,12 @@ buildPythonPackage rec {
> [...]
>      description = "Framework for writing tests";
>      homepage = "https://github.com/pytest-dev/pytest";
> -    license = licenses.mit;
> -    maintainers = with maintainers; [ domenkozar lovek323 madjar lsix ];
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ domenkozar lovek323 madjar lsix ];
>    };
>  }

>  I found more than 12k+ matches for lib.mdDoc, and more than 50 such appearances on systemd-unit-options.nix, why?

Likely because they were added for all descriptions during the docs migration.

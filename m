From: "leungbk" <leungbk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages.pycairo: backport test fix
Date: Wed, 22 Nov 2023 10:57:19 +0000
Message-ID: <269158.rc1401870617@nixpkgs.nixlore.dev>
In-Reply-To: <269158.patch.8a3eb935ace3@nixpkgs.nixlore.dev>
References: <269158@nixpkgs.nixlore.dev> <269158.patch.8a3eb935ace3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269158#discussion_r1401870617
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python2-modules/pycairo/default.nix b/pkgs/development/python2-modules/pycairo/default.nix
> @@ -22,6 +22,10 @@ buildPythonPackage rec {
>      sha256 = "142145a2whvlk92jijrbf3i2bqrzmspwpysj0bfypw0krzi0aa6j";
>    };
>  
> +  patches = [
> +    ./test-svgsurface.patch # https://github.com/pygobject/pycairo/commit/678edd94d8a6dfb5d51f9c3549e6ee8c90a73744
> +  ];
> +

```suggestion
  patches = [
    (fetchpatch {
      url = "https://github.com/pygobject/pycairo/commit/678edd94d8a6dfb5d51f9c3549e6ee8c90a73744.patch";
      sha256 = "sha256-HmP69tUGYxZvJ/M9FJHwHTCjb9Kf4aWRyMT4wSymrT0=";
    })
  ];

```

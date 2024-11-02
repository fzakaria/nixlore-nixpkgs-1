From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.easy-thumbnails: 2.8.5 -> 2.10.0
Date: Sat, 02 Nov 2024 15:36:09 +0000
Message-ID: <352059.rc1826589815@nixpkgs.nixlore.dev>
In-Reply-To: <352059.patch.ffa28b938f68@nixpkgs.nixlore.dev>
References: <352059@nixpkgs.nixlore.dev> <352059.patch.ffa28b938f68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352059#discussion_r1826589815
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/easy-thumbnails/default.nix b/pkgs/development/python-modules/easy-thumbnails/default.nix
> @@ -7,37 +7,55 @@
> [...]
> +  disabled = pythonOlder "3.9";
>  
>    src = fetchPypi {
> -    inherit pname version;
> +    inherit version;
> +    pname = "easy_thumbnails";
>      hash = "sha256-0AlGL815Ht8kluXtRtBEcS4aBrfUYA5M8oEgAumQTvU=";
>    };

Might as well switch to git, to prevent this pname breakage for good.

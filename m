From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.devito: 4.8.3 -> 4.8.6
Date: Fri, 10 May 2024 09:21:26 +0000
Message-ID: <305047.rc1596510414@nixpkgs.nixlore.dev>
In-Reply-To: <305047.rc1585099031@nixpkgs.nixlore.dev>
References: <305047@nixpkgs.nixlore.dev> <305047.rc1585099031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305047#discussion_r1596510414
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/devito/default.nix b/pkgs/development/python-modules/devito/default.nix
> @@ -121,5 +122,13 @@ buildPythonPackage rec {
>      changelog = "https://github.com/devitocodes/devito/releases/tag/v${version}";
>      license = licenses.mit;
>      maintainers = with maintainers; [ atila ];
> +    broken =

This was actually a problem with `contexttimer` which seems unmaintained and is not building on python 3.12.
This was required by devito's optional dependency pyevolve which I have thus removed.

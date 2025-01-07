From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.wandb: skip failing tests
Date: Tue, 07 Jan 2025 16:24:46 +0000
Message-ID: <371094.rc1905739468@nixpkgs.nixlore.dev>
In-Reply-To: <371094.rc1904602092@nixpkgs.nixlore.dev>
References: <371094@nixpkgs.nixlore.dev> <371094.rc1904602092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371094#discussion_r1905739468
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spacy/default.nix b/pkgs/development/python-modules/spacy/default.nix
> @@ -46,6 +46,12 @@ buildPythonPackage rec {
>      hash = "sha256-Szfr0lraQFmw3J4Ik+cN3l34NIUymgaO8EWA5wiSpl0=";
>    };
>  
> +  postPatch = ''
> +    # unpin numpy

> let's avoid comments in nix strings since they affect the drv hash

That would make the diff look worse in case `postPatch` ever has to be extended.

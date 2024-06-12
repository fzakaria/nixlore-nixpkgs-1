From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.babel: adopt; modernize
Date: Wed, 12 Jun 2024 08:20:18 +0000
Message-ID: <319168.rc1636030273@nixpkgs.nixlore.dev>
In-Reply-To: <319168.patch.6a8d070c52be@nixpkgs.nixlore.dev>
References: <319168@nixpkgs.nixlore.dev> <319168.patch.6a8d070c52be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319168#discussion_r1636030273
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/babel/default.nix b/pkgs/development/python-modules/babel/default.nix
> @@ -29,9 +29,9 @@ buildPythonPackage rec {
>      hash = "sha256-aRmGfbA2OYuiHrXHoPayirjLw656c6ROvjSudKTn02M=";
>    };
>  
> -  nativeBuildInputs = [ setuptools ];
> +  build-system = [ setuptools ];
>  
> -  propagatedBuildInputs = lib.optionals (pythonOlder "3.9") [ pytz ];
> +  dependencies = lib.optionals (pythonOlder "3.9") [ pytz ];

We could maybe drop this but whatever

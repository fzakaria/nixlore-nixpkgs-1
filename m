From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.yaspin: fix build, minor cleanup, python311Packages.termcolor: update meta
Date: Thu, 18 Jan 2024 09:42:59 +0000
Message-ID: <281299.rc1457181487@nixpkgs.nixlore.dev>
In-Reply-To: <281299.rc1456140486@nixpkgs.nixlore.dev>
References: <281299@nixpkgs.nixlore.dev> <281299.rc1456140486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281299#discussion_r1457181487
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yaspin/default.nix b/pkgs/development/python-modules/yaspin/default.nix
> @@ -30,13 +31,13 @@ buildPythonPackage rec {
> [...]
>    ];
>  
> -  postPatch = ''
> -    # https://github.com/pavdmyt/yaspin/pull/212
> -    substituteInPlace pyproject.toml \
> -      --replace 'termcolor-whl = "1.1.2"' 'termcolor = "*"'
> +  preCheck = ''
> +    # tests assert for \033 which gets turned off in termcolor when TERM dumb is used which is used by nix

If you want to but that doesn't really matter, not like we are going to update it anytime soon.

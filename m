From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.autopep8: add support for python 3.12
Date: Fri, 01 Mar 2024 14:05:21 +0000
Message-ID: <292563.rc1509058452@nixpkgs.nixlore.dev>
In-Reply-To: <292563.patch.43724ca07635@nixpkgs.nixlore.dev>
References: <292563@nixpkgs.nixlore.dev> <292563.patch.43724ca07635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292563#discussion_r1509058452
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/autopep8/default.nix b/pkgs/development/python-modules/autopep8/default.nix
> @@ -28,6 +34,15 @@ buildPythonPackage rec {
> [...]
> +  patches = [
> +    # patch to support python 3.12. To remove after updating autopep8 to version > 2.0.4
> +    (fetchpatch {
> +      name = "fix-python-3.12.patch";
> +      url = "https://github.com/hhatto/autopep8/compare/8f12c0a..af7399d.diff";
> +      hash = "sha256-stRGgx1sJj02jAKTOETr+AJ/XGrBpaElUk57uyMBofE=";
> +    })
> +  ];

And this right below src.

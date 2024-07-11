From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.python-ldap: fix build
Date: Thu, 11 Jul 2024 23:28:20 +0000
Message-ID: <326321.rc1674818607@nixpkgs.nixlore.dev>
In-Reply-To: <326321.patch.9719ed90ec79@nixpkgs.nixlore.dev>
References: <326321@nixpkgs.nixlore.dev> <326321.patch.9719ed90ec79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326321#discussion_r1674818607
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-ldap/default.nix b/pkgs/development/python-modules/python-ldap/default.nix
> @@ -35,7 +35,16 @@ buildPythonPackage rec {
> [...]
> +      postPatch = ''
> +        substituteInPlace setuptools/_distutils/util.py \
> +          --replace-fail \
> +            "from distutils.util import byte_compile" \
> +            "from setuptools._distutils.util import byte_compile"
> +      '';
> +    })
> +  ];

I think we agreed on Matrix that this seems really wrong, but not on exactly what’s going on here or how it should be fixed. If this is required it should at least be in the main `setuptools` package, I guess.

From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.python-ldap: fix build
Date: Sat, 13 Jul 2024 10:55:40 +0000
Message-ID: <326321.rc1676806374@nixpkgs.nixlore.dev>
In-Reply-To: <326321.rc1674818607@nixpkgs.nixlore.dev>
References: <326321@nixpkgs.nixlore.dev> <326321.rc1674818607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326321#discussion_r1676806374
X-GitHub-Login: phaer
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

Thanks for the explaination. I miss-understood that the fix was wrong per se, my new understanding is that `python3.pkgs.setuptools` might be a better place to get it's behavior a bit closer to conventional venvs.

> If we don’t want to deal with it we could just make setuptools propagate a PYTHONPATH > that lets distutils be found directly. I presume there’s a reason they did it the way > they did, though.

Thef first link @wegank posted seems to imply the reason could be to shadow an (older) distutils from the standard library where available:

> This hack (ab)uses the `extra_path` behavior in Setuptools to install a `.pth` file with implicit behavior on startup to give higher precedence to the local version of `distutils` over the version from the standard library.

 This doesn't seem like a concern for us if we apply only for python >=3.12 (where there is no distutils in stdlib)

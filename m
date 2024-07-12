From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.python-ldap: fix build
Date: Fri, 12 Jul 2024 10:47:08 +0000
Message-ID: <326321.rc1675673120@nixpkgs.nixlore.dev>
In-Reply-To: <326321.rc1674818607@nixpkgs.nixlore.dev>
References: <326321@nixpkgs.nixlore.dev> <326321.rc1674818607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326321#discussion_r1675673120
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

For context, the relevant code: https://github.com/pypa/setuptools/blob/634d81da556bde64279f36348fd94c7f4ad13bfb/setuptools/_distutils/util.py#L406-L446

From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.python-ldap: fix build
Date: Fri, 12 Jul 2024 11:57:27 +0000
Message-ID: <326321.rc1675743173@nixpkgs.nixlore.dev>
In-Reply-To: <326321.rc1674818607@nixpkgs.nixlore.dev>
References: <326321@nixpkgs.nixlore.dev> <326321.rc1674818607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326321#discussion_r1675743173
X-GitHub-Login: wegank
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

> At first glance it looks like it would only affect the non-propagated build-system of this specific package. Is it about the import of an explicitly internal vendored distutils from setuptools? Or am I missing something obvious?

Setuptools [provides a .pth file](https://github.com/pypa/setuptools/blob/e304e4dc00f588c9e247b4660c2fb0a194415be8/setup.py#L39-L81) to make the vendored distutils importable via `import distutils` [at every Python startup](https://docs.python.org/3/library/site.html#module-site), except that the mechanism [doesn't work for Nix](https://github.com/cython/cython/pull/5754#issuecomment-1752102480). As a result, we're making PRs to solve missing distutils issues that don't exist on other distros.

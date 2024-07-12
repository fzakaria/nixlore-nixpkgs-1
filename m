From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.python-ldap: fix build
Date: Fri, 12 Jul 2024 10:46:33 +0000
Message-ID: <326321.rc1675672513@nixpkgs.nixlore.dev>
In-Reply-To: <326321.rc1674818607@nixpkgs.nixlore.dev>
References: <326321@nixpkgs.nixlore.dev> <326321.rc1674818607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326321#discussion_r1675672513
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

Well, this is breaking on something `setuptools` is doing internally. It’s generating a script that references `distutils.util`, running it, and hitting an error. Therefore, either `python-ldap` is somehow holding `setuptools` in a way that is really wrong and triggering this error (and therefore we should patch `python-ldap`, not `setuptools`), or this would be broken in more packages than just `python-ldap`, so we should fix it in our `setuptools` package, or in our general Python environment handling if there’s something we’re doing to cause it. Patching `setuptools` only within `python-ldap` can’t be the right answer.

And indeed, @wegank’s link confirms to me that it’s an issue with our Python environment. Perhaps we should include this hack in our `setuptools` package for now until we figure out a better fix? Do we know the exact chain of features/code that cause `setuptools` to start executing this vendored `distutils` code path?

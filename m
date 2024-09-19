From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update pyside2/shiboken2 and sip4 to Python 3.12
Date: Thu, 19 Sep 2024 03:35:02 +0000
Message-ID: <327976.rc1766102047@nixpkgs.nixlore.dev>
In-Reply-To: <327976.patch.b65dfc316107@nixpkgs.nixlore.dev>
References: <327976@nixpkgs.nixlore.dev> <327976.patch.b65dfc316107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327976#discussion_r1766102047
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sip/4.x.nix b/pkgs/development/python-modules/sip/4.x.nix
> @@ -30,6 +31,12 @@ buildPythonPackage rec {
>      })
>    ];
>  
> +  postPatch = lib.optionalString (pythonAtLeast "3.12") ''
> +    substituteInPlace configure.py --replace-fail "from distutils" "from setuptools._distutils"
> +  '';
> +
> +  propagatedBuildInputs = lib.optional (pythonAtLeast "3.12") setuptools;

Is this because it uses distutils at runtime?

From: "Pleune" <Pleune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update pyside2/shiboken2 and sip4 to Python 3.12
Date: Fri, 20 Sep 2024 03:13:40 +0000
Message-ID: <327976.rc1767894143@nixpkgs.nixlore.dev>
In-Reply-To: <327976.rc1766102047@nixpkgs.nixlore.dev>
References: <327976@nixpkgs.nixlore.dev> <327976.rc1766102047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327976#discussion_r1767894143
X-GitHub-Login: Pleune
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

I think it is possible that your new changes in #342948 removing the long replace will mean we must also add distutils here from some sip usages, or it may not import correctly.

From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pyqt6: 6.7.0.dev2404081550 -> 6.8.0.dev2410061818
Date: Wed, 16 Oct 2024 10:20:09 +0000
Message-ID: <348697.rc1802818495@nixpkgs.nixlore.dev>
In-Reply-To: <348697.rc1802110027@nixpkgs.nixlore.dev>
References: <348697@nixpkgs.nixlore.dev> <348697.rc1802110027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348697#discussion_r1802818495
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqt/6.x.nix b/pkgs/development/python-modules/pyqt/6.x.nix
> @@ -55,8 +54,10 @@ buildPythonPackage rec {
>      verbose = true
>      EOF
>  
> +    # pythonRelaxDeps doesn't work and the wanted versions are not released AFAIK
>      substituteInPlace pyproject.toml \
> -      --replace-fail 'version = "${version}"' 'version = "${lib.versions.pad 3 version}"'

It failed to build when leaving it in place and builds without it so I assumed it was fine to remove.

I'm mainly doing this PR to try and un-block master and https://github.com/NixOS/nixpkgs/pull/348417. If anyone is more experienced with python packages I would be happy to hand over the reigns since I don't really know what I'm doing.

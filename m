From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pyqt6: 6.7.0.dev2404081550 -> 6.8.0.dev2410061818
Date: Wed, 16 Oct 2024 12:34:25 +0000
Message-ID: <348697.rc1803020667@nixpkgs.nixlore.dev>
In-Reply-To: <348697.rc1802110027@nixpkgs.nixlore.dev>
References: <348697@nixpkgs.nixlore.dev> <348697.rc1802110027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348697#discussion_r1803020667
X-GitHub-Login: NickCao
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

I tried running nixpkgs-review, and the resulting version number is not accepted by multiple dependent packages, we should keep the patching and fix it.

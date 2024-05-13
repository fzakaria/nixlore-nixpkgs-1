From: "vinnymeller" <vinnymeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uxsim: 1.1.1 -> 1.3.0
Date: Mon, 13 May 2024 13:46:59 +0000
Message-ID: <311372.rc1598509029@nixpkgs.nixlore.dev>
In-Reply-To: <311372.patch.1553285a1131@nixpkgs.nixlore.dev>
References: <311372@nixpkgs.nixlore.dev> <311372.patch.1553285a1131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311372#discussion_r1598509029
X-GitHub-Login: vinnymeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uxsim/default.nix b/pkgs/development/python-modules/uxsim/default.nix
> @@ -46,24 +45,20 @@ buildPythonPackage rec {
> [...]
> -
> +  pythonImportsCheck = [ "uxsim" ];
>  
>    # QT_PLUGIN_PATH is required to be set for the program to produce its images
>    # our patch sets it to $NIX_QT_PLUGIN_PATH if QT_PLUGIN_PATH is not set
>    # and here we replace this string with the actual path to qt plugins
>    postInstall = ''
> -    substituteInPlace $out/${python3.sitePackages}/uxsim/__init__.py \

using `python3` here was causing the python3.12 build failure that I didn't notice

From: "vancluever" <vancluever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.keyutils: fix build
Date: Thu, 26 Oct 2023 16:52:11 +0000
Message-ID: <263500.rc1373469224@nixpkgs.nixlore.dev>
In-Reply-To: <263500.rc1373416893@nixpkgs.nixlore.dev>
References: <263500@nixpkgs.nixlore.dev> <263500.rc1373416893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263500#discussion_r1373469224
X-GitHub-Login: vancluever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keyutils/default.nix b/pkgs/development/python-modules/keyutils/default.nix
> @@ -16,7 +16,12 @@ buildPythonPackage rec {
>      substituteInPlace setup.py --replace '"pytest-runner"' ""
>    '';
>  
> +  postConfigure = ''
> +    ${cython}/bin/cython keyutils/_keyutils.pyx

Correcting now. Is there any tooling (linter, etc) that I can use to check for these kinds of errors in the future aside from just knowing that it will available in the build environment PATH?

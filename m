From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Make openai-triton/pytorch free again (and various fixes)
Date: Mon, 30 Oct 2023 23:07:24 +0000
Message-ID: <263048.rc1376889085@nixpkgs.nixlore.dev>
In-Reply-To: <263048.rc1376819262@nixpkgs.nixlore.dev>
References: <263048@nixpkgs.nixlore.dev> <263048.rc1376819262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263048#discussion_r1376889085
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cvxpy/default.nix b/pkgs/development/python-modules/cvxpy/default.nix
> @@ -45,6 +46,7 @@ buildPythonPackage rec {
>      scipy
>      scs
>      setuptools
> +    pybind11

Torch does in fact need it.
cvxpy compiled and tested fine with moving setuptools and pybind11 to nativeBuildInputs so I'll just change the commit

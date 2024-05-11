From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.stim: update substitute pattern; unbreak
Date: Sat, 11 May 2024 06:28:50 +0000
Message-ID: <310747.rc1597369839@nixpkgs.nixlore.dev>
In-Reply-To: <310747.rc1597368521@nixpkgs.nixlore.dev>
References: <310747@nixpkgs.nixlore.dev> <310747.rc1597368521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310747#discussion_r1597369839
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stim/default.nix b/pkgs/development/python-modules/stim/default.nix
> @@ -32,7 +32,7 @@ buildPythonPackage rec {
>    postPatch = ''
>      # asked to relax this in https://github.com/quantumlib/Stim/issues/623
>      substituteInPlace pyproject.toml \
> -      --replace "pybind11==" "pybind11>="
> +      --replace "pybind11~=" "pybind11>="

eh, it doesn't really matter. the failure case if the substitution fails is the build is fine because the versions match or the build fails because they don't. and the failure case already logs and is plenty clear:

https://hydra.nixos.org/build/257538603/nixlog/1/tail

so i went with quiet.

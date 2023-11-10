From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.labgrid: fix the build
Date: Fri, 10 Nov 2023 06:10:35 +0000
Message-ID: <266451.rc1388953160@nixpkgs.nixlore.dev>
In-Reply-To: <266451.rc1388711272@nixpkgs.nixlore.dev>
References: <266451@nixpkgs.nixlore.dev> <266451.rc1388711272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266451#discussion_r1388953160
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/labgrid/default.nix b/pkgs/development/python-modules/labgrid/default.nix
> @@ -32,13 +35,17 @@ buildPythonPackage rec {
> [...]
>  
> -  patches = [
> -    # Pyserial within Nixpkgs already includes the necessary fix, remove the
> -    # pyserial version check from labgrid.
> -    ./0001-serialdriver-remove-pyserial-version-check.patch
> +  # pythonRelaxDepsHook is used to relax all dependencies. Can be removed with
> +  # the next labgrid release, master already switched to more relaxed
> +  # dependencies.

Indeed, removing it also lets the package build. I looked into the docs and code, but couldn't find out why I no longer need to remove the hard dependencies inside the `pyproject.toml`. If someone knows why please post :smile: Pushed a version without `pythonRelaxDepsHook`.

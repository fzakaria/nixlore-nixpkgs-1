From: "Sail0rd" <Sail0rd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.natural: init at 0.2.0
Date: Thu, 13 Jun 2024 08:01:29 +0000
Message-ID: <318827.rc1637767090@nixpkgs.nixlore.dev>
In-Reply-To: <318827.rc1636040790@nixpkgs.nixlore.dev>
References: <318827@nixpkgs.nixlore.dev> <318827.rc1636040790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318827#discussion_r1637767090
X-GitHub-Login: Sail0rd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/natural/default.nix b/pkgs/development/python-modules/natural/default.nix
> @@ -0,0 +1,25 @@
> +{ buildPythonPackage
> +, fetchFromGitHub
> +, lib
> +}:
> +buildPythonPackage rec {
> +  pname = "natural";
> +  version = "0.2.0";
> +  format = "setuptools";

of course, here is what I have when trying to build using `pyproject = true;`
```
ERROR Backend 'setuptools.build_meta:__legacy__' is not available.
error: builder for '/nix/store/dzcyibsbfnryhz4xr169baq8hkbw625s-python3.11-natural-0.2.0.drv' failed with exit code 1;
       last 10 log lines:
       >   File "<frozen importlib._bootstrap>", line 1204, in _gcd_import
       >   File "<frozen importlib._bootstrap>", line 1176, in _find_and_load
       >   File "<frozen importlib._bootstrap>", line 1126, in _find_and_load_unlocked
       >   File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
       >   File "<frozen importlib._bootstrap>", line 1204, in _gcd_import
       >   File "<frozen importlib._bootstrap>", line 1176, in _find_and_load
       >   File "<frozen importlib._bootstrap>", line 1140, in _find_and_load_unlocked
       > ModuleNotFoundError: No module named 'setuptools'
       >
       > ERROR Backend 'setuptools.build_meta:__legacy__' is not available.
       For full logs, run 'nix log /nix/store/dzcyibsbfnryhz4xr169baq8hkbw625s-python3.11-natural-0.2.0.drv'.
```

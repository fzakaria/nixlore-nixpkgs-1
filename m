From: "Rconybea" <Rconybea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.sphinxcontrib-ditaa: init at 1.0.2
Date: Mon, 06 May 2024 14:34:33 +0000
Message-ID: <309426.rc1591105748@nixpkgs.nixlore.dev>
In-Reply-To: <309426.rc1590571290@nixpkgs.nixlore.dev>
References: <309426@nixpkgs.nixlore.dev> <309426.rc1590571290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309426#discussion_r1591105748
X-GitHub-Login: Rconybea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-ditaa/default.nix b/pkgs/development/python-modules/sphinxcontrib-ditaa/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +, sphinx
> +, ditaa
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "sphinxcontrib-ditaa";
> +  version = "1.0.2";
> +  format = "setuptools";

Looks like although pyproject=true tries to fallback to setuptools,  it's not entirely turnkey.    Get this trace:
```
error: builder for '/nix/store/jlcx6d5n43l1a4vwvb35ixnni76mc9pq-python3.11-sphinxcontrib-ditaa-1.0.2.drv' failed with exit code 1;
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
       For full logs, run 'nix-store -l /nix/store/jlcx6d5n43l1a4vwvb35ixnni76mc9pq-python3.11-sphinxcontrib-ditaa-1.0.2.drv'.
error: 1 dependencies of derivation '/nix/store/caxg5qf24skhkik07k845mk91iy16j82-nix-shell-env.drv' failed to build
```
Trying with explicit setuptools dependency

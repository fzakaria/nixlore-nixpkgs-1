From: "cwp" <cwp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix venv creation in Python environments
Date: Sun, 17 Mar 2024 19:35:42 +0000
Message-ID: <275701.rc1527599374@nixpkgs.nixlore.dev>
In-Reply-To: <275701.patch.5b259db5ac73@nixpkgs.nixlore.dev>
References: <275701@nixpkgs.nixlore.dev> <275701.patch.5b259db5ac73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275701#discussion_r1527599374
X-GitHub-Login: cwp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/tests.nix b/pkgs/development/interpreters/python/tests.nix
> @@ -59,27 +69,48 @@ let
> [...]
>        # Python 2 does not support venv
>        # TODO: PyPy executable name is incorrect, it should be pypy-c or pypy-3c instead of pypy and pypy3.
> -      plain-venv = rec {
> -        env = runCommand "${python.name}-venv" {} ''
> -          ${python.interpreter} -m venv $out
> +      plain-venv-links = rec {
> +        env = runCommand "${python.name}-venv-links" {} ''
> +          ${python.interpreter} -m venv --system-site-packages --symlinks --without-pip $out

Again, a more representative invocation of venv.

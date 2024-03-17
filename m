From: "cwp" <cwp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix venv creation in Python environments
Date: Sun, 17 Mar 2024 19:34:00 +0000
Message-ID: <275701.rc1527599151@nixpkgs.nixlore.dev>
In-Reply-To: <275701.patch.5b259db5ac73@nixpkgs.nixlore.dev>
References: <275701@nixpkgs.nixlore.dev> <275701.patch.5b259db5ac73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275701#discussion_r1527599151
X-GitHub-Login: cwp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/tests.nix b/pkgs/development/interpreters/python/tests.nix
> @@ -39,11 +39,21 @@ let
> [...]
> -      nixenv-virtualenv = rec {
> -        env = runCommand "${python.name}-virtualenv" {} ''
> -          ${pythonVirtualEnv.interpreter} -m virtualenv venv
> -          mv venv $out
> +      # Use virtualenv with symlinks from a Nix env.
> +      nixenv-virtualenv-links = rec {
> +        env = runCommand "${python.name}-virtualenv-links" {} ''
> +          ${pythonVirtualEnv.interpreter} -m virtualenv --system-site-packages --symlinks --no-seed $out

This invocation of virtualenv is more representative of what we want to be able to support.

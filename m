From: "cwp" <cwp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix venv creation in Python environments
Date: Sun, 17 Mar 2024 19:38:05 +0000
Message-ID: <275701.rc1527599794@nixpkgs.nixlore.dev>
In-Reply-To: <275701.patch.5b259db5ac73@nixpkgs.nixlore.dev>
References: <275701@nixpkgs.nixlore.dev> <275701.patch.5b259db5ac73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275701#discussion_r1527599794
X-GitHub-Login: cwp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/tests.nix b/pkgs/development/interpreters/python/tests.nix
> @@ -91,11 +122,21 @@ let
> [...]
> -      mkdir $out
> +
> +      # run the tests by invoking the interpreter directly
> +      ${attrs.interpreter} -m unittest discover --verbose tests | tee "$out/direct.txt"
> +
> +      # run the tests by invoking the interpreter via $PATH
> +      export PATH="$(dirname ${attrs.interpreter}):$PATH"
> +      "$(basename ${attrs.interpreter})" -m unittest discover --verbose tests | tee "$out/path.txt"

This tests the scenario that @3541 discovered - invoking the python interpreter via $PATH.

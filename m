From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] meson: replace hardcoded python command
Date: Thu, 23 May 2024 19:49:09 +0000
Message-ID: <313977.rc1612226396@nixpkgs.nixlore.dev>
In-Reply-To: <313977.rc1612199202@nixpkgs.nixlore.dev>
References: <313977@nixpkgs.nixlore.dev> <313977.rc1612199202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313977#discussion_r1612226396
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meson/package.nix b/pkgs/by-name/me/meson/package.nix
> @@ -118,7 +118,7 @@ python3.pkgs.buildPythonApplication rec {
>      ''test cases/osx/7 bitcode''
>    ])
>    ++ [
> -    ''HOME="$TMPDIR" python ./run_project_tests.py''
> +    ''HOME="$TMPDIR" ${python3.interpreter} ./run_project_tests.py''

Ah, that’s in the `checkPhase`, should be fine-ish then, unless someone takes the herculean effort of making `doCheck = true` by default in stdenv instead of always disabling it for build ≠ host case.
FWIW `python.interpreter` is an alias for `${python}/bin/${executable}`, so I *think* using `executable` would be better, assuming that `python` is already in PATH/nativeBuildInputs. Otherwise LGTM 👍

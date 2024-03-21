From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix venv creation in Python environments
Date: Thu, 21 Mar 2024 07:57:12 +0000
Message-ID: <297628.rc1533384205@nixpkgs.nixlore.dev>
In-Reply-To: <297628.patch.96118850f323@nixpkgs.nixlore.dev>
References: <297628@nixpkgs.nixlore.dev> <297628.patch.96118850f323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297628#discussion_r1533384205
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/wrapper.nix b/pkgs/development/interpreters/python/wrapper.nix
> @@ -35,14 +35,22 @@ let
> [...]
>            cd "$path/bin"
>            for prg in *; do
>              if [ -f "$prg" ]; then
>                rm -f "$out/bin/$prg"
>                if [ -x "$prg" ]; then
> -                makeWrapper "$path/bin/$prg" "$out/bin/$prg" --set NIX_PYTHONPREFIX "$out" --set NIX_PYTHONEXECUTABLE ${pythonExecutable} --set NIX_PYTHONPATH ${pythonPath} ${lib.optionalString (!permitUserSite) ''--set PYTHONNOUSERSITE "true"''} ${lib.concatStringsSep " " makeWrapperArgs}
> +                if [ -f ".$prg-wrapped" ]; then
> +                  echo "#!${pythonExecutable}" > "$out/bin/$prg"

Correct me if I am wrong, but does this assume that *all* executables in linked Python packages are Python scripts? This is an assumption that cannot be made; it's not uncommon to have shell scripts in `bin/` and binaries *can* occur as well. Replacing the shebang can be done, but it needs to be checked that it is a Python interpreter, and preferably also exactly the same interpreter. The latter should actually always be the case, if not, we have another problem (e.g. with overriding somewhere).

In time we should aim to not wrap packages at build time.

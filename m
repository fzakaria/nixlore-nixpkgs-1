From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Python fix venv
Date: Tue, 07 Jan 2025 15:43:05 +0000
Message-ID: <358823.rc1905652837@nixpkgs.nixlore.dev>
In-Reply-To: <358823.rc1905635502@nixpkgs.nixlore.dev>
References: <358823@nixpkgs.nixlore.dev> <358823.rc1905635502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358823#discussion_r1905652837
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/wrapper.nix b/pkgs/development/interpreters/python/wrapper.nix
> @@ -42,7 +42,15 @@ let
>              if [ -f "$prg" ]; then
>                rm -f "$out/bin/$prg"
>                if [ -x "$prg" ]; then
> -                makeWrapper "$path/bin/$prg" "$out/bin/$prg" --set NIX_PYTHONPREFIX "$out" --set NIX_PYTHONEXECUTABLE ${pythonExecutable} --set NIX_PYTHONPATH ${pythonPath} ${lib.optionalString (!permitUserSite) ''--set PYTHONNOUSERSITE "true"''} ${lib.concatStringsSep " " makeWrapperArgs}
> +                if [ -f ".$prg-wrapped" ] && ( cat ".$prg-wrapped" | head -n 1 | grep -q "python" ) ; then
> +                  echo "#!${pythonExecutable}" >> "$out/bin/$prg"
> +                  echo "import os" >> "$out/bin/$prg"
> +                  echo 'os.environ["NIX_PYTHON_IN_ENV"] = "true"' >> "$out/bin/$prg"

Also, it might be better to **replace** the old shebang with the new one, instead of just prepending the new one. Prepending the new shebang means that the resulting derivation contains references to **both** the old and the new python executable, which might be confusing/suboptimal in terms of why-depends/requisites/closures.

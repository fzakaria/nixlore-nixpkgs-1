From: "MagicRB" <MagicRB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Python fix venv
Date: Fri, 20 Dec 2024 01:19:22 +0000
Message-ID: <358823.rc1893318794@nixpkgs.nixlore.dev>
In-Reply-To: <358823.rc1861165560@nixpkgs.nixlore.dev>
References: <358823@nixpkgs.nixlore.dev> <358823.rc1861165560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358823#discussion_r1893318794
X-GitHub-Login: MagicRB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/wrapper.nix b/pkgs/development/interpreters/python/wrapper.nix
> @@ -42,7 +42,15 @@ let
> [...]
>                rm -f "$out/bin/$prg"
>                if [ -x "$prg" ]; then
> -                makeWrapper "$path/bin/$prg" "$out/bin/$prg" --set NIX_PYTHONPREFIX "$out" --set NIX_PYTHONEXECUTABLE ${pythonExecutable} --set NIX_PYTHONPATH ${pythonPath} ${lib.optionalString (!permitUserSite) ''--set PYTHONNOUSERSITE "true"''} ${lib.concatStringsSep " " makeWrapperArgs}
> +                if [ -f ".$prg-wrapped" ] && ( cat ".$prg-wrapped" | head -n 1 | grep -q "python" ) ; then
> +                  echo "#!${pythonExecutable}" > "$out/bin/$prg"
> +                  echo "import os" > "$out/bin/$prg"
> +                  echo 'os.environ["NIX_PYTHON_IN_ENV"] = "true"' > "$out/bin/$prg"
> +                  cat ".$prg-wrapped" >> "$out/bin/$prg"

@RuRo while i agree that removing the wrapper would be better, adding is easier than removing :) and less error prone. This way we don't have to make sure we never remove anything by accident, because we never remove anything.

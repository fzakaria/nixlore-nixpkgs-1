From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix venv creation in Python environments
Date: Sun, 07 Apr 2024 16:23:40 +0000
Message-ID: <297628.rc1555005523@nixpkgs.nixlore.dev>
In-Reply-To: <297628.patch.96118850f323@nixpkgs.nixlore.dev>
References: <297628@nixpkgs.nixlore.dev> <297628.patch.96118850f323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297628#discussion_r1555005523
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/wrapper.nix b/pkgs/development/interpreters/python/wrapper.nix
> @@ -35,14 +35,22 @@ let
> [...]
>            for prg in *; do
>              if [ -f "$prg" ]; then
>                rm -f "$out/bin/$prg"
>                if [ -x "$prg" ]; then
> -                makeWrapper "$path/bin/$prg" "$out/bin/$prg" --set NIX_PYTHONPREFIX "$out" --set NIX_PYTHONEXECUTABLE ${pythonExecutable} --set NIX_PYTHONPATH ${pythonPath} ${lib.optionalString (!permitUserSite) ''--set PYTHONNOUSERSITE "true"''} ${lib.concatStringsSep " " makeWrapperArgs}
> +                if [ -f ".$prg-wrapped" ]; then
> +                  echo "#!${pythonExecutable}" > "$out/bin/$prg"
> +                  sed -e '1d' -e '3d' ".$prg-wrapped" >> "$out/bin/$prg"

Assuming line 3 here is wrong. In normal wrappers this is line 2 and when injecting the wrapper this could be any line, since it is skipping comments IIRC.

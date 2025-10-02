From: "gabyx" <gabyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix venv creation in Python environments
Date: Thu, 02 Oct 2025 18:12:38 +0000
Message-ID: <297628.rc2399664028@nixpkgs.nixlore.dev>
In-Reply-To: <297628.rc1555005523@nixpkgs.nixlore.dev>
References: <297628@nixpkgs.nixlore.dev> <297628.rc1555005523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297628#discussion_r2399664028
X-GitHub-Login: gabyx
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

@cwp : This fix is really important to get proper python environments and it would be really cool to see if you could make another PR which fixes this, as it got reverted. Thanks alot for your work!

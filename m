From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix Python venv creation
Date: Fri, 12 Jul 2024 09:32:51 +0000
Message-ID: <326094.rc1675587785@nixpkgs.nixlore.dev>
In-Reply-To: <326094.patch.74fd490acc8d@nixpkgs.nixlore.dev>
References: <326094@nixpkgs.nixlore.dev> <326094.patch.74fd490acc8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326094#discussion_r1675587785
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

The main reason this original PR got reverted, was the assumption that you can undo every wrapper by deleting those lines which sometimes deleted legit python code like for pretalx.

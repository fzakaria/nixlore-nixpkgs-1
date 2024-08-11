From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] singularity-tools: miscellaneous fixes (2nd round)
Date: Sun, 11 Aug 2024 12:45:57 +0000
Message-ID: <333843.rc1712980044@nixpkgs.nixlore.dev>
In-Reply-To: <333843.patch.c2eb0aa56e90@nixpkgs.nixlore.dev>
References: <333843@nixpkgs.nixlore.dev> <333843.patch.c2eb0aa56e90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333843#discussion_r1712980044
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/singularity-tools/default.nix b/pkgs/build-support/singularity-tools/default.nix
> @@ -108,14 +116,14 @@ rec {
> [...]
> -            for c in ${toString contents} ; do
> -              for f in $c/bin/* ; do
> -                if [ ! -e bin/$(basename $f) ] ; then
> -                  ln -s $f bin/
> +            for c in ${lib.escapeShellArgs contents} ; do
> +              for f in "$c"/bin/* ; do
> +                if [ ! -e "bin/$(basename "$f")" ] ; then
> +                  ln -s "$f" bin/

May not be in scope for the PR but it's maybe worth linking

- https://github.com/NixOS/nixpkgs/issues/93122
- https://github.com/NixOS/nixpkgs/pull/93082

...from here

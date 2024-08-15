From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] singularity-tools: miscellaneous fixes (2nd round)
Date: Thu, 15 Aug 2024 11:22:49 +0000
Message-ID: <333843.rc1718280195@nixpkgs.nixlore.dev>
In-Reply-To: <333843.rc1712980479@nixpkgs.nixlore.dev>
References: <333843@nixpkgs.nixlore.dev> <333843.rc1712980479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333843#discussion_r1718280195
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/singularity-tools/default.nix b/pkgs/build-support/singularity-tools/default.nix
> @@ -108,14 +116,14 @@ rec {
> [...]
> +              cp -r "$f" "./$f"
> +            done < "$layerClosure"
> 
> -            for c in ${toString contents} ; do
> -              for f in $c/bin/* ; do
> -                if [ ! -e bin/$(basename $f) ] ; then
> -                  ln -s $f bin/
> +            for c in ${lib.escapeShellArgs contents} ; do

This needs to be fixed, but the previous iteration's expression already uses `toString` so this behaviour isn't new and we can fix it later

From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] singularity-tools: miscellaneous fixes (2nd round)
Date: Sun, 11 Aug 2024 12:48:17 +0000
Message-ID: <333843.rc1712980479@nixpkgs.nixlore.dev>
In-Reply-To: <333843.patch.c2eb0aa56e90@nixpkgs.nixlore.dev>
References: <333843@nixpkgs.nixlore.dev> <333843.patch.c2eb0aa56e90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333843#discussion_r1712980479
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

Some people would disagree, but I think that passing values as bash variables or files is preferable to template rendering, especially when it comes to this kind of potentially long lists.

That is, I'd `read` from `$contents`, or, better yet, enable `__structuredAttrs` and iterate over `"${contents[@]}"`

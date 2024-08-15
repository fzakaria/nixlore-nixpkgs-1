From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] singularity-tools: miscellaneous fixes (2nd round)
Date: Thu, 15 Aug 2024 12:01:21 +0000
Message-ID: <333843.rc1718310540@nixpkgs.nixlore.dev>
In-Reply-To: <333843.rc1712980479@nixpkgs.nixlore.dev>
References: <333843@nixpkgs.nixlore.dev> <333843.rc1712980479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333843#discussion_r1718310540
X-GitHub-Login: ShamrockLee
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

I'll add a TODO comment then.

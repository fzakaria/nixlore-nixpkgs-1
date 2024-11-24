From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] singularity-tools: miscellaneous fixes (2nd round)
Date: Sun, 24 Nov 2024 09:01:55 +0000
Message-ID: <333843.rc1855399687@nixpkgs.nixlore.dev>
In-Reply-To: <333843.rc1712979592@nixpkgs.nixlore.dev>
References: <333843@nixpkgs.nixlore.dev> <333843.rc1712979592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333843#discussion_r1855399687
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/singularity-tools/default.nix b/pkgs/build-support/singularity-tools/default.nix
> @@ -108,14 +116,14 @@ rec {
>  
>              # Build /bin and copy across closure
>              mkdir -p bin ./${builtins.storeDir}
> -            for f in $(cat $layerClosure) ; do
> -              cp -ar $f ./$f
> -            done
> +            while IFS= read -r f; do
> +              cp -r "$f" "./$f"

> > It requires root privileges to create a file owned by root:root
>
> It doesn't? In particular, this works:
>
> ```
> with import <nixpkgs> { };
> 
> runCommand "abc" { } ''
>   cp -ar ${hello}/ $out/
> ''
> ```
Oops! I remember that it wasn't when I first worked on it.

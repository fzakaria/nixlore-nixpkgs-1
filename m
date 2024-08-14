From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] singularity-tools: miscellaneous fixes (2nd round)
Date: Wed, 14 Aug 2024 19:35:55 +0000
Message-ID: <333843.rc1717460737@nixpkgs.nixlore.dev>
In-Reply-To: <333843.rc1712979592@nixpkgs.nixlore.dev>
References: <333843@nixpkgs.nixlore.dev> <333843.rc1712979592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333843#discussion_r1717460737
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

> I'm seeing that if I do
> 
> ```nix
> $ touch a
> $ chmod +x a
> $ cp a b
> $ stat b
> ```
> 
> ...`b`s still has the +x bit, but I don't know why

For `cp`, `-a` (`--archive`) implies `--preserve all`, which means preserving all *attributes*, including `mode`, `ownership`, `timestamps`, `links` (hard links), `context` (SELinux or SMACK security context), `xattr`. `cp` preserves the file mode by default but not the file ownership.

It requires root privileges to create a file owned by `root:root`, which is why it requires root privileges to `cp -ra` from a store object.

> I wonder why `-a` is not necessary.

The initial purpose of preserving ownership might be to please Nix when using Nix inside the container. However, the container Nix store is inherently broken from Nix's perspective, as it doesn't include the database.

Cc: @jbedo, the original author of `singularity-tools`.

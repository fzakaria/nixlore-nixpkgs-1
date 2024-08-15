From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] singularity-tools: miscellaneous fixes (2nd round)
Date: Thu, 15 Aug 2024 12:51:54 +0000
Message-ID: <333843.rc1718359632@nixpkgs.nixlore.dev>
In-Reply-To: <333843.patch.c2eb0aa56e90@nixpkgs.nixlore.dev>
References: <333843@nixpkgs.nixlore.dev> <333843.patch.c2eb0aa56e90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333843#discussion_r1718359632
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/singularity-tools/default.nix b/pkgs/build-support/singularity-tools/default.nix
> @@ -108,14 +116,19 @@ rec {
>  
>              # Build /bin and copy across closure
>              mkdir -p bin ./${builtins.storeDir}
> -            for f in $(cat $layerClosure) ; do
> -              cp -ar $f ./$f
> -            done
> +            while IFS= read -r f; do
> +              cp -r "$f" "./$f"

Let's add a short comment that this used to be `-a`, then wait for ofborg-eval and merge

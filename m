From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/ec2-metadata-fetcher: decompress EC2 user data if compressed
Date: Sat, 27 Apr 2024 14:02:58 +0000
Message-ID: <290346.rc1581835775@nixpkgs.nixlore.dev>
In-Reply-To: <290346.patch.d09e847072fc@nixpkgs.nixlore.dev>
References: <290346@nixpkgs.nixlore.dev> <290346.patch.d09e847072fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290346#discussion_r1581835775
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/ec2-metadata-fetcher.sh b/nixos/modules/virtualisation/ec2-metadata-fetcher.sh
> @@ -60,7 +60,18 @@ get_imds() {
> [...]
>  }
>  
> +try_decompress() {
> +  ftype=$(file --brief "$1")
> +  case $ftype in
> +    gzip*)
> +      echo "decompressing: $1"
> +      temp=$(mktemp)

This sets a global variable `temp`. Given it's such a commonly used variable name, are we confident that by writing to it, something else won't break?

A few possible alternatives:
* declare a local variable (just under `try_decompress`, since case statements can't declare local variables, so I just learned :o )
* avoid the need for a variable, e.g. `mv "$1" "$1.gz"; gunzip "$1.gz";`

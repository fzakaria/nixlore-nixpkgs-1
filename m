From: "johnnywalker" <johnnywalker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/ec2-metadata-fetcher: decompress EC2 user data if compressed
Date: Tue, 14 May 2024 21:14:57 +0000
Message-ID: <290346.rc1600655627@nixpkgs.nixlore.dev>
In-Reply-To: <290346.rc1581835775@nixpkgs.nixlore.dev>
References: <290346@nixpkgs.nixlore.dev> <290346.rc1581835775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290346#discussion_r1600655627
X-GitHub-Login: johnnywalker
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

Thanks for catching this! I previously debated about renaming the downloaded file but wasn't sure of the community's preference. I'm happy to do either and have declared a local variable for now.

Also, thanks for sharing the bit about case statements!

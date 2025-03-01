From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openrct2: 0.4.19.1 -> 0.4.20, asset fixes and overall cleanup
Date: Sat, 01 Mar 2025 00:17:53 +0000
Message-ID: <385785.rc1976156564@nixpkgs.nixlore.dev>
In-Reply-To: <385785.rc1976125594@nixpkgs.nixlore.dev>
References: <385785@nixpkgs.nixlore.dev> <385785.rc1976125594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385785#discussion_r1976156564
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openrct2/package.nix b/pkgs/by-name/op/openrct2/package.nix
> @@ -118,12 +110,17 @@ stdenv.mkDerivation {
> [...]
>  
>    postUnpack = ''
> -    mkdir -p $sourceRoot/data/assetpack
> +    mkdir -p $sourceRoot/data/{object,sequence}
> +    unzip -o ${objects} -d $sourceRoot/data/object
> +    unzip -o ${openmsx} -d $sourceRoot/data
> +    unzip -o ${opensfx} -d $sourceRoot/data
> +    unzip -o ${title-sequences} -d $sourceRoot/data/sequence

I tried doing this but found it's easier to download & extract to the sourceRoot. There are duplicate directories in the archives.

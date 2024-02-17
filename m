From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: configurable compression schema
Date: Sat, 17 Feb 2024 21:53:03 +0000
Message-ID: <289584.rc1493426663@nixpkgs.nixlore.dev>
In-Reply-To: <289584.patch.4b603ad9cd26@nixpkgs.nixlore.dev>
References: <289584@nixpkgs.nixlore.dev> <289584.patch.4b603ad9cd26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289584#discussion_r1493426663
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -761,16 +792,27 @@ rec {
> [...]
>        mkdir inputs/$name
> -      tar -I pigz -xf $item -C inputs/$name
> +
> +      last_image_mime=$(file --mime-type -b $item)
> +      case $last_image_mime in
> +        "application/x-tar") ${compressors.none.decompress};;
> +        "application/zstd") ${compressors.zstd.decompress};;
> +        "application/gzip") ${compressors.gz.decompress};;

```suggestion
        "application/gzip") ${compressors.gz.decompress};;
        *) echo "error: unexpected layer type $last_image_mime"; exit 1
          ;;
```

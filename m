From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: configurable compression schema
Date: Sat, 17 Feb 2024 21:57:28 +0000
Message-ID: <289584.rc1493429184@nixpkgs.nixlore.dev>
In-Reply-To: <289584.patch.4b603ad9cd26@nixpkgs.nixlore.dev>
References: <289584@nixpkgs.nixlore.dev> <289584.patch.4b603ad9cd26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289584#discussion_r1493429184
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -787,7 +829,13 @@ rec {
> [...]
>      # Create tarball and gzip
> -    tar -C image --hard-dereference --sort=name --mtime="@$SOURCE_DATE_EPOCH" --owner=0 --group=0 --xform s:'^./':: -c . | pigz -nTR > $out
> +    tar -C image --hard-dereference --sort=name --mtime="@$SOURCE_DATE_EPOCH" --owner=0 --group=0 --xform s:'^./':: -c . | (
> +      case $last_image_mime in
> +        "application/x-tar") ${compressors.none.compress};;
> +        "application/zstd") ${compressors.zstd.compress};;
> +        "application/gzip") ${compressors.gz.compress};;
> +      esac

```suggestion
        # `*)` not needed; already checked.
      esac
```

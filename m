From: "athre0z" <athre0z@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: configurable compression schema
Date: Sun, 18 Feb 2024 12:18:04 +0000
Message-ID: <289584.rc1493753033@nixpkgs.nixlore.dev>
In-Reply-To: <289584.rc1493426663@nixpkgs.nixlore.dev>
References: <289584@nixpkgs.nixlore.dev> <289584.rc1493426663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289584#discussion_r1493753033
X-GitHub-Login: athre0z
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

Yes. I'm not sure where exactly it is specified, but it appears to be enabled by default in `runCommand`. Adding a `set | grep SHELLOPTS` as the first line prints:

```
merge-docker-images> SHELLOPTS=braceexpand:errexit:hashall:interactive-comments:pipefail
```

While running the tests.

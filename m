From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] fetch{rpm,deb}: init
Date: Wed, 27 Nov 2024 23:21:04 +0000
Message-ID: <359152.rc1861338298@nixpkgs.nixlore.dev>
In-Reply-To: <359152.rc1861325747@nixpkgs.nixlore.dev>
References: <359152@nixpkgs.nixlore.dev> <359152.rc1861325747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359152#discussion_r1861338298
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchrpm/default.nix b/pkgs/build-support/fetchrpm/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +
> +      # Step 1: Extract rpm
> +      pushd $out
> +      rpm2cpio $downloadedFile | cpio -idmv
> +      popd
> +
> +      # Step 2: Decompress
> +      find $out -type f \( -iname "*.tar" -o -iname "*.tar.gz" -o -iname "*.tar.xz" -o -iname "*.tar.bz2" -o -iname "*.tar.zst" \) -exec sh -c 'for archive; do tar -xf "$archive" -C "$(dirname "$archive")"; done' sh {} +

That's fair. Can I confirm you want me to apply this change?

```suggestion
      find $out -type f \( -iname "*.tar" -o -iname "*.tar.gz" -o -iname "*.tar.xz" -o -iname "*.tar.bz2" -o -iname "*.tar.zst" \) -exec bash -c 'for archive; do tar -xf "$archive" -C "$(dirname "$archive")"; done' bash {} +
```

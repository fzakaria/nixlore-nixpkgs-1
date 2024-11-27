From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] fetch{rpm,deb}: init
Date: Wed, 27 Nov 2024 22:59:40 +0000
Message-ID: <359152.rc1861325814@nixpkgs.nixlore.dev>
In-Reply-To: <359152.patch.450bc21a1ce5@nixpkgs.nixlore.dev>
References: <359152@nixpkgs.nixlore.dev> <359152.patch.450bc21a1ce5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359152#discussion_r1861325814
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchrpm/default.nix b/pkgs/build-support/fetchrpm/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +      rpm2cpio $downloadedFile | cpio -idmv
> +      popd
> +
> +      # Step 2: Decompress
> +      find $out -type f \( -iname "*.tar" -o -iname "*.tar.gz" -o -iname "*.tar.xz" -o -iname "*.tar.bz2" -o -iname "*.tar.zst" \) -exec sh -c 'for archive; do tar -xf "$archive" -C "$(dirname "$archive")"; done' sh {} +
> +
> +      # Step 3: Fix dangling symlinks
> +      find "$out" -type l | while read -r symlink; do

Same `print0` feedback

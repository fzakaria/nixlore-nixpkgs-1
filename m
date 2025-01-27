From: "junjihashimoto" <junjihashimoto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.importCargoLock: allow duplicated packages with git.
Date: Mon, 27 Jan 2025 18:30:25 +0000
Message-ID: <282798.rc1931009154@nixpkgs.nixlore.dev>
In-Reply-To: <282798.rc1930930999@nixpkgs.nixlore.dev>
References: <282798@nixpkgs.nixlore.dev> <282798.rc1930930999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282798#discussion_r1931009154
X-GitHub-Login: junjihashimoto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/import-cargo-lock.nix b/pkgs/build-support/rust/import-cargo-lock.nix
> @@ -260,17 +287,34 @@ registry = "$registry"
> [...]
> +          if [ ! -d $out/$gitdir ] ; then
> +            mkdir $out/$gitdir
> +          fi
> +          ln -s "$crate" $out/$gitdir/$(basename "$crate" | cut -c 34-)
> +          # This is to handle the case of referencing a package with a relative path.
> +          if [ ! -e "$out/$gitdir/$package_name" ] ; then
> +            ln -s "$crate" "$out/$gitdir/$package_name"
> +          fi

Thank you for pointing that out. This might not be necessary.

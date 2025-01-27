From: "junjihashimoto" <junjihashimoto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.importCargoLock: allow duplicated packages with git.
Date: Mon, 27 Jan 2025 18:21:19 +0000
Message-ID: <282798.rc1930998036@nixpkgs.nixlore.dev>
In-Reply-To: <282798.rc1930926247@nixpkgs.nixlore.dev>
References: <282798@nixpkgs.nixlore.dev> <282798.rc1930926247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282798#discussion_r1930998036
X-GitHub-Login: junjihashimoto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/import-cargo-lock.nix b/pkgs/build-support/rust/import-cargo-lock.nix
> @@ -260,17 +287,34 @@ registry = "$registry"
> [...]
> +          fi
> +          ln -s "$crate" $out/$gitdir/$(basename "$crate" | cut -c 34-)
> +          # This is to handle the case of referencing a package with a relative path.
> +          if [ ! -e "$out/$gitdir/$package_name" ] ; then
> +            ln -s "$crate" "$out/$gitdir/$package_name"
> +          fi
> +        else
> +          ln -s "$crate" $out/$(basename "$crate" | cut -c 34-)

As long as the above mkCrate is running, it will never be reached, so it can be deleted.

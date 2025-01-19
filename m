From: "diniamo" <diniamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umu-launcher[-unwrapped]: init at 1.1.4
Date: Sun, 19 Jan 2025 05:05:36 +0000
Message-ID: <369259.rc1921418491@nixpkgs.nixlore.dev>
In-Reply-To: <369259.rc1921402402@nixpkgs.nixlore.dev>
References: <369259@nixpkgs.nixlore.dev> <369259.rc1921402402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369259#discussion_r1921418491
X-GitHub-Login: diniamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/um/umu-launcher-unwrapped/package.nix b/pkgs/by-name/um/umu-launcher-unwrapped/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +    # HACK: I didn't look too far into the Python installer, but I couldn't
> +    # find a way to get a proper output directory structure without a patch.
> +    # Using --destdir instead of --prefix results in the installer thinking
> +    # that $out is actually the root of the filesystem, and ends up installing
> +    # files to $out$out and $out${python3}. Setting DESTDIR to an empty string
> +    # is also not an option, since then the installer would try to install the
> +    # python package files into python3's store path instead of $out.
> +    ./makefile-installer-prefix.patch

I feel like that makes things more ambiguous, since, I assume, it relies on flags that are set by the builder. It's slightly better though, so I'll more or less apply it.

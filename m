From: "Mikilio" <Mikilio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zen-browser: init at 1.0.1-a.22
Date: Thu, 21 Nov 2024 18:31:07 +0000
Message-ID: <347222.rc1852659867@nixpkgs.nixlore.dev>
In-Reply-To: <347222.rc1849860495@nixpkgs.nixlore.dev>
References: <347222@nixpkgs.nixlore.dev> <347222.rc1849860495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347222#discussion_r1852659867
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zen-browser-unwrapped/package.nix b/pkgs/by-name/ze/zen-browser-unwrapped/package.nix
> @@ -0,0 +1,436 @@
> [...]
> +  # HEAD commit, `git apply`, and likely a few other operations.
> +  preConfigure = ''
> +    export HOME="$TMPDIR"
> +    git config --global user.email "nixbld@localhost"
> +    git config --global user.name "nixbld"
> +    git init
> +    git add --all
> +    git commit -m 'nixpkgs'

> So if that `.git` folder at all changes (which has happened previously while making this package) the `src` derivation becomes unreproducible.

This is a quite surprising result, after all `leaveDotGit`does some[ post-processing](https://github.com/NixOS/nixpkgs/blob/b4928123e82958b821bf652b27c3c87b80af5bcf/pkgs/build-support/fetchgit/nix-prefetch-git#L255) to avoid that. The `.git` folder should not change in a way that does not get cleaned up this way. I don't mean to suggest making this a stopper for merging, but it would be nice to investigate why this is happening and make a new issue for that.

Meanwhile, this workaround can be left here with a note to change it after the issue is fixed. Should be better than relying on a hack permanently.

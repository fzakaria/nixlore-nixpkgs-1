From: "matthewpi" <matthewpi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zen-browser: init at 1.0.1-a.22
Date: Thu, 21 Nov 2024 17:25:06 +0000
Message-ID: <347222.rc1852569596@nixpkgs.nixlore.dev>
In-Reply-To: <347222.rc1849860495@nixpkgs.nixlore.dev>
References: <347222@nixpkgs.nixlore.dev> <347222.rc1849860495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347222#discussion_r1852569596
X-GitHub-Login: matthewpi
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

> I am sorry if that question sounds dumb, but why is the following statement true?
> 
> > Normally you would use `fetchgit` with `leaveDotGit = true`, however that leads to reproducibility issues, ..."

The issue is the contents of the `.git` folder may not always be exactly bit-to-bit reproducible. If we use `leaveDotGit = true` the `src` derivation will contain a `.git` folder which is then placed into the Nix store. So if that `.git` folder at all changes (which has happened previously while making this package) the `src` derivation becomes unreproducible.

Instead, if we make `.git` folder during the build that doesn't get copied to the Nix store, you avoid the reproducibility issues of the `.git` folder itself being different, even if the commit hash, git log, etc all are identical.

I do realize how strange this sounds, but since the change was made to remove `leaveDotGit` from this package, nobody has reported any reproducibility issues for this package.

From: "matthewpi" <matthewpi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zen-browser: init at 1.0.1-a.22
Date: Thu, 21 Nov 2024 17:42:07 +0000
Message-ID: <347222.rc1852592548@nixpkgs.nixlore.dev>
In-Reply-To: <347222.rc1849860495@nixpkgs.nixlore.dev>
References: <347222@nixpkgs.nixlore.dev> <347222.rc1849860495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347222#discussion_r1852592548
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

> This means that we will have to create a new `.git` every time Zen is updated, no?

Not sure what you mean. The `.git` folder is only created so `surfer` can run it's git commands. As long as it doesn't embed the commit hash or dates, there is no problem.

Zen updating doesn't change the package build other than the hash for `src` and `firefoxSrc` (if the Firefox version has changed).

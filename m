From: "youwen5" <youwen5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zen-browser: init at 1.0.1-a.22
Date: Thu, 21 Nov 2024 17:33:54 +0000
Message-ID: <347222.rc1852581556@nixpkgs.nixlore.dev>
In-Reply-To: <347222.rc1849860495@nixpkgs.nixlore.dev>
References: <347222@nixpkgs.nixlore.dev> <347222.rc1849860495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347222#discussion_r1852581556
X-GitHub-Login: youwen5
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

This means that we will have to create a new `.git` every time Zen is updated, no?

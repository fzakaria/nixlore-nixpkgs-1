From: "Ari-43" <Ari-43@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zen-browser: init at 1.0.1-a.22
Date: Thu, 21 Nov 2024 13:27:46 +0000
Message-ID: <347222.rc1852061857@nixpkgs.nixlore.dev>
In-Reply-To: <347222.rc1849860495@nixpkgs.nixlore.dev>
References: <347222@nixpkgs.nixlore.dev> <347222.rc1849860495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347222#discussion_r1852061857
X-GitHub-Login: Ari-43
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

After doing a little research it seems the hashed data is supposed to include the system time down to the second. 

- [Why does git commit --amend change the hash even if I don't make any changes?](https://stackoverflow.com/questions/23791999/why-does-git-commit-amend-change-the-hash-even-if-i-dont-make-any-changes)
- [How is git commit sha1 formed](https://gist.github.com/masak/2415865)
- [What are Git hashes?](https://graphite.dev/guides/git-hashing#how-is-a-git-hash-generated)

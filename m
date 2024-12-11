From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zen-browser: init at 1.23.4b
Date: Wed, 11 Dec 2024 00:29:39 +0000
Message-ID: <363992.rc1879135054@nixpkgs.nixlore.dev>
In-Reply-To: <363992.rc1878608590@nixpkgs.nixlore.dev>
References: <363992@nixpkgs.nixlore.dev> <363992.rc1878608590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363992#discussion_r1879135054
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zen-browser-unwrapped/package.nix b/pkgs/by-name/ze/zen-browser-unwrapped/package.nix
> @@ -0,0 +1,436 @@
> [...]
> +
> +  # To the person reading this wondering what is going on here, this is what
> +  # happens when a build process relies on Git. Normally you would use `fetchgit`
> +  # with `leaveDotGit = true`, however that leads to reproducibility issues, so
> +  # instead we create our own Git repo with a single commit.
> +  #
> +  # `surfer` (the build tool made for zen-browser) uses git to read the latest
> +  # HEAD commit, `git apply`, and likely a few other operations.

There are a lot of git uses though: https://github.com/search?q=repo%3Azen-browser%2Fsurfer+%27git%27&type=code

~~I have NodeJS experience and could sumit a patch to use [isomorphic-git](https://www.npmjs.com/package/isomorphic-git) instead to remove the git dependency if that would be helpful.~~ Never mind, it doesn't support some git commands that are needed.

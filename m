From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixfmt-tree: remove `tree-root-file` default
Date: Fri, 16 May 2025 19:40:54 +0000
Message-ID: <407681.rc2093588649@nixpkgs.nixlore.dev>
In-Reply-To: <407681.patch.a371ed99e11d@nixpkgs.nixlore.dev>
References: <407681@nixpkgs.nixlore.dev> <407681.patch.a371ed99e11d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407681#discussion_r2093588649
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixfmt-tree/package.nix b/pkgs/by-name/ni/nixfmt-tree/package.nix
> @@ -122,49 +121,63 @@ treefmtWithConfig.overrideAttrs {
> [...]
> +          cp ../unformatted.nix a.nix
> +          cp ../unformatted.nix dir/b.nix
> +
> +          git init
> +          git add .
> +          git commit -m "Initial commit"
> +
> +          treefmt dir

This is now failing with:

> Error: path dir not inside the tree root /nix/store

However, I don't understand why treefmt things the tree-root is `/nix/store`:

`pwd`, `realpath .`, and `git rev-parse --show-toplevel` all print `/build/repo`.

`realpath dir` also prints `/build/repo/dir`.

Am I missing something @brianmcgee ?

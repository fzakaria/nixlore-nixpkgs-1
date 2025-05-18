From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixfmt-tree: remove `tree-root-file` default
Date: Sun, 18 May 2025 09:34:45 +0000
Message-ID: <407681.rc2094458052@nixpkgs.nixlore.dev>
In-Reply-To: <407681.rc2093588649@nixpkgs.nixlore.dev>
References: <407681@nixpkgs.nixlore.dev> <407681.rc2093588649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407681#discussion_r2094458052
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

If I explicitly set `walk = "git"`, it works as intended.

So I guess there's an issue with setting the default `walk`?

Isn't it supposed to default to `"git"` when in a git repo? I can't see a default [in the docs](https://treefmt.com/latest/getting-started/configure/#walk) though.

From: "brianmcgee" <brianmcgee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixfmt-tree: remove `tree-root-file` default
Date: Sun, 18 May 2025 16:12:50 +0000
Message-ID: <407681.rc2094567785@nixpkgs.nixlore.dev>
In-Reply-To: <407681.rc2093588649@nixpkgs.nixlore.dev>
References: <407681@nixpkgs.nixlore.dev> <407681.rc2093588649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407681#discussion_r2094567785
X-GitHub-Login: brianmcgee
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

`auto` is the default `--walk` value, where it tries `git` and falls back to `filesystem`. 

https://github.com/numtide/treefmt/blob/60f791c3eab687018be002e470c8c119cc55c275/walk/walk.go#L205-L212

The code for detecting a git repo is here:

https://github.com/numtide/treefmt/blob/60f791c3eab687018be002e470c8c119cc55c275/walk/git.go#L146-L153

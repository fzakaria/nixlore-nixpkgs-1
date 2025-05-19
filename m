From: "brianmcgee" <brianmcgee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixfmt-tree: remove `tree-root-file` default
Date: Mon, 19 May 2025 08:09:19 +0000
Message-ID: <407681.rc2095109648@nixpkgs.nixlore.dev>
In-Reply-To: <407681.rc2093588649@nixpkgs.nixlore.dev>
References: <407681@nixpkgs.nixlore.dev> <407681.rc2093588649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407681#discussion_r2095109648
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

Yeah, it's not being coerced yet, which is why you needed to set `walk` to `git`. 

I need to have a think about the correct way to handle things when `walk` is `auto`.

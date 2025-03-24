From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] vim*: organize
Date: Mon, 24 Mar 2025 02:59:54 +0000
Message-ID: <392471.rc2009392147@nixpkgs.nixlore.dev>
In-Reply-To: <392471.patch.f9af047fc043@nixpkgs.nixlore.dev>
References: <392471@nixpkgs.nixlore.dev> <392471.patch.f9af047fc043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392471#discussion_r2009392147
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/luaPackagePlugins.nix b/pkgs/applications/editors/vim/plugins/luaPackagePlugins.nix
> @@ -0,0 +1,48 @@
> [...]
> +  buildNeovimPlugin,
> +  neovim-unwrapped,
> +}:
> +let
> +  luaPackages = neovim-unwrapped.lua.pkgs;
> +in
> +self: super:
> +(

I don't think we need these parentheses, I think they're a holdover from the old `//`

Also: tempting to combine the two let-in blocks, i.e. move the `luaPackages` binding into the later let-in block.

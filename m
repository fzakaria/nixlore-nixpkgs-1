From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.peek-nvim: build JS
Date: Fri, 02 May 2025 16:37:14 +0000
Message-ID: <403252.rc2071875344@nixpkgs.nixlore.dev>
In-Reply-To: <403252.rc2071771473@nixpkgs.nixlore.dev>
References: <403252@nixpkgs.nixlore.dev> <403252.rc2071771473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403252#discussion_r2071875344
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -2748,9 +2749,27 @@ in
> [...]
> +      example = wrapNeovimUnstable neovim-unwrapped {
> +        plugins = [ self.peek-nvim ];
> +        luaRcContent = ''
> +          require("peek").setup({})
> +          vim.api.nvim_create_user_command("PeekOpen", require("peek").open, {})
> +          vim.api.nvim_create_user_command("PeekClose", require("peek").close, {})
> +        '';
> +        # wrapperArgs = "--prefix PATH : ${lib.makeBinPath [ deno ]}";

Ok, let's go for simplicity then.

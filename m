From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.codesnap-nvim: init at 2024-05-08
Date: Fri, 21 Jun 2024 08:54:12 +0000
Message-ID: <321030.rc1648643521@nixpkgs.nixlore.dev>
In-Reply-To: <321030.rc1646661431@nixpkgs.nixlore.dev>
References: <321030@nixpkgs.nixlore.dev> <321030.rc1646661431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321030#discussion_r1648643521
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -400,6 +403,50 @@
> [...]
> +      postInstall = let
> +        extension = if stdenv.isDarwin then "dylib" else "so";
> +      in ''
> +        cp ${codesnap-lib}/lib/libgenerator.${extension} lua/generator.so
> +      '';
> +
> +      doInstallCheck = true;
> +      nvimRequireCheck = "codesnap";

So I was able to make the plugin work with just a single keymap:
```lua
vim.keymap.set(
  'n',
  '<leader>cs',
  ':lua require("codesnap").setup({save_path="/tmp/out.png"})<CR>:norm! ggVG<CR>:CodeSnapSave txt<CR>',
  { desc = 'Snap Code' }
)
```
Which is basically a combination of 3 commands:
1. `:lua require("codesnap").setup({save_path="/tmp/out.png"})`: setup & set out path for the snapshot
2. `:norm! ggVG`: go to top, select all the code until the bottom
3. `:CodeSnapSave txt`: snap that with document type `txt`

I'm having difficulties adding this to the `vimCommandHook`, though, which I think only checks that the command exists.

My attempt is at https://github.com/eljamm/nixpkgs/commit/0a9aa3ddb7919bc6732cfff1dd1fb448e536215c

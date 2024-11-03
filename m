From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Adding some new vim plugins
Date: Sun, 03 Nov 2024 09:44:50 +0000
Message-ID: <353253.c2453346197@nixpkgs.nixlore.dev>
In-Reply-To: <353253@nixpkgs.nixlore.dev>
References: <353253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353253#issuecomment-2453346197
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, thank you for your contribution.
In its current state, your PR doesn't do much. Here is how you should operate.

For each plugin:
1. Add the plugin's `JohnDoe/foo.nvim` handle in the `vim-plugin-names` file (like you have done).
2. Edit `pkgs/editors/vim/plugins/generated.nix` and manually add the relevant snippet for your new plugin.
  1. Warning: the attribute name should be `foo-nvim` but `pname` should remain `foo.nvim`.
  2. Look for the last commit on the plugin's github repo and fill the corresponding date (in `version`) and `rev`.
  3. At first, leave the hash empty and try to build the plugin with: `nix-build -A vimPlugins.foo-nvim`
  4. Get the hash from the failed build and put it in the `hash` field.
3. If the plugin has **mandatory** dependencies, edit the `pkgs/editors/vim/plugins/overrides.nix` file and add the `nvimRequireCheck` attribute.
5. Commit the changes for this individual plugin: `vimPlugins.foo-nvim: init at 202X-YY-ZZ`

Please, feel free to ask if the process is unclear.

Also, you can join the [nixpkgs neovim room](https://matrix.to/#/#nixpkgs-vim:nixos.org) if you want to ask your questions there.

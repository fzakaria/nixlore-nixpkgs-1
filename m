From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Adding some new vim plugins
Date: Sun, 03 Nov 2024 11:42:50 +0000
Message-ID: <353253.c2453396385@nixpkgs.nixlore.dev>
In-Reply-To: <353253@nixpkgs.nixlore.dev>
References: <353253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353253#issuecomment-2453396385
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I followed the documentation in [nixpkgs](https://github.com/nixos/nixpkgs/blob/master/doc/languages-frameworks/vim.section.md) which just says to run `nix-shell -p vimPluginsUpdater --run 'vim-plugins-updater add "[owner]/[name]"'` for each new plugin, which I have done. Is the documentation out of date or did I miss something?

Yes, the documentation is incomplete in this regard.
Running the script with the `add` subcommand does nothing more than editing the `vim-plugin-names` file. This is not enough to effectively add the package.
Normally, you could subsequently run `vim-plugins-updater` without arguments to update `generated.nix`, but this has the unpleasant side effect of updating all vim plugins.

Thus, I recommend you to follow the process I have described above.
We are working on improving the script to automatize this.

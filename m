From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.agitator-nvim: init at 2024-03-17
Date: Fri, 23 Aug 2024 07:59:01 +0000
Message-ID: <322762.c2306516147@nixpkgs.nixlore.dev>
In-Reply-To: <322762@nixpkgs.nixlore.dev>
References: <322762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322762#issuecomment-2306516147
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @lunik1,

Would you mind rebasing (or more accurately recreating) this PR when you have a moment? It should ideally look like this:

```bash
git clone https://github.com/lunik1/nixpkgs && cd nixpkgs
git remote add upstream https://github.com/NixOS/nixpkgs
git fetch upstream
git checkout upstream/master
git branch -d agitator.nvim
git switch -c agitator.nvim
nix-shell -p vimPluginsUpdater --run 'vim-plugins-updater add "emmanueltouzery/agitator.nvim"'
nix-shell -p vimPluginsUpdater --run 'vim-plugins-updater --no-commit'
# then go to `pkgs/applications/editors/vim/plugins/generated.nix`
# and only include changes for this plugin
git commit --amend --no-edit
git push -f origin
```

From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins.cmp-vimtex: init at 2024-02-26
Date: Fri, 23 Aug 2024 06:21:49 +0000
Message-ID: <297549.c2306374468@nixpkgs.nixlore.dev>
In-Reply-To: <297549@nixpkgs.nixlore.dev>
References: <297549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297549#issuecomment-2306374468
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @catarial,

There should be only one commit, please recreate PR like this:

```bash
git clone https://github.com/catarial/nixpkgs && cd nixpkgs
git remote add upstream https://github.com/NixOS/nixpkgs
git fetch upstream
git checkout upstream/master
git branch -d cmp-vimtex
git switch -c cmp-vimtex
nix-shell -p vimPluginsUpdater --run 'vim-plugins-updater add "micangl/cmp-vimtex"'
nix-shell -p vimPluginsUpdater --run 'vim-plugins-updater --no-commit'
# then go to `pkgs/applications/editors/vim/plugins/generated.nix`
# and only include changes for this plugin
git commit --amend --no-edit
git push -f origin
```

Also, I noticed this plugin relies on `nvim-cmp`. Would it be possible to add them as dependencies, similar to [here](https://github.com/NixOS/nixpkgs/blob/bd4f00ac7fa6b641777b5a7fb08911c456b4ed01/pkgs/applications/editors/vim/plugins/overrides.nix#L197-L199)?

From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nerdy-nvim: init at unstable 2023-10-09
Date: Thu, 22 Aug 2024 14:42:07 +0000
Message-ID: <267655.c2304849904@nixpkgs.nixlore.dev>
In-Reply-To: <267655@nixpkgs.nixlore.dev>
References: <267655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267655#issuecomment-2304849904
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @jfvillablanca,

Would you mind rebasing (or more accurately recreating) this PR when you have a moment? It should ideally look like this:

```bash
git clone https://github.com/jfvillablanca/nixpkgs && cd nixpkgs
git remote add upstream https://github.com/NixOS/nixpkgs
git fetch upstream
git checkout upstream/master
git branch -d nerdy-nvim
git switch -c nerdy-nvim upstream/master
nix-shell -p vimPluginsUpdater --run 'vim-plugins-updater add "2KAbhishek/nerdy.nvim"'
nix-shell -p vimPluginsUpdater --run 'vim-plugins-updater -n'
# then go to `pkgs/applications/editors/vim/plugins/generated.nix`
# and only include changes for this plugin
git commit --amend --no-edit
git push -f origin
```

If it's not something you're concerned about anymore, feel free to close the PR—no worries at all. I totally understand if too much time has passed.

---

I noticed this plugin relies on dressing.nvim and treesitter. Would it be possible to add them as dependencies, similar to [here](https://github.com/NixOS/nixpkgs/blob/bd4f00ac7fa6b641777b5a7fb08911c456b4ed01/pkgs/applications/editors/vim/plugins/overrides.nix#L197-L199)?

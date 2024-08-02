From: "biggiesmallsAG" <biggiesmallsAG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tree-sitter-nu grammar doesnt load in Neovim
Date: Fri, 02 Aug 2024 01:39:10 +0000
Message-ID: <331650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331650
X-GitHub-Login: biggiesmallsAG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The grammar package for tree-sitter-nu called by nvim-treesitter.withPlugins is never picked up by Neovim (v0.10.0).
### Steps To Reproduce
Steps to reproduce the behavior:
Install the grammar, open neovim, run checkhealth, see that the grammar's are loaded or not

### Expected behavior
The grammar should be loaded by neovim and usable in a .nu (nushell file)

### Screenshots
![image](https://github.com/user-attachments/assets/ffaeb761-c4b8-44ba-8f83-08773614fa3e)
![image](https://github.com/user-attachments/assets/501b4425-d9f3-42f8-8923-057e430085d5)
![image](https://github.com/user-attachments/assets/d98f094d-6184-4952-8c11-3de20bb6df77)


### Additional context
From what i can see, the "nu" folder is linked to the tree-sitter-nu-grammar-0.22.5 folder in the nix store but it doesnt follow the same mechanism as the other grammars do:

The queries folder is a **parent of nu which is a parent of nu** which is a parent of the queries (highlights/indents/injections) like so:
/n/s/brkhrsr7nklxgd63ngg2mw7vkvd9fjmk-vim-pack-dir/pack/myNeovimPackages/start/vimplugin-treesitter-grammar-nu/queries/nu/nu/queries

Other grammars are as follows:
/n/s/b/pack/myNeovimPackages/start/vimplugin-treesitter-grammar-python/queries/python/queries

### Notify maintainers
@Profpatsch 


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
❯ : nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.32, NixOS, 24.05 (Uakari), 24.05.20240531.63dacb4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/wzx1ba5hqqfa23vfrvqmfmkpj25p37mr-source`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/331650

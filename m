From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvim-treesitter update.py fails if ran directly
Date: Thu, 04 Apr 2024 10:20:21 +0000
Message-ID: <300471.c2036778807@nixpkgs.nixlore.dev>
In-Reply-To: <300471@nixpkgs.nixlore.dev>
References: <300471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300471#issuecomment-2036778807
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

since you haven't shared your error, I'll assume you hit:
```
stripping (with command strip and flags -S -p) in  /nix/store/3c9zhxvgl3gfzjja7q5wq57y9c6pmj9r-neovim-0.9.5/lib /nix/store/3c9zhxvgl3gfzjja7q5wq57y9c6pmj9r-neovim-0.9.5/bin
Traceback (most recent call last):
  File "/home/teto/nixpkgs/./pkgs/applications/editors/vim/plugins/nvim-treesitter/update.py", line 97, in <module>
    generated = update_grammars(sys.argv[1])
                                ~~~~~~~~^^^
IndexError: list index out of range
```
replace args with argv and maybe run `pkgs/applications/editors/vim/plugins/nvim-treesitter/update.py $(nix-build -A vimPlugins.nvim-treesitter)` ? feel free to add a parser to make it more obvious how to use it. We import this script in the vim updater if you want to see how it's called.

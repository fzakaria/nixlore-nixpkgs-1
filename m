From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Bug] Custom tree-sitter grammars broken
Date: Mon, 18 Nov 2024 14:22:28 +0000
Message-ID: <356274.c2483190878@nixpkgs.nixlore.dev>
In-Reply-To: <356274@nixpkgs.nixlore.dev>
References: <356274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356274#issuecomment-2483190878
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FWIW this also broke [my config](https://github.com/obreitwi/dot_nixos/blob/eeda1885df5fb8c769de75d910544fb273c5a348/modules/home/neovim/treesitter.nix#L10-L29). I currently have to comment out these lines and the [playground](https://github.com/NixOS/nixpkgs/blob/294fb30959cbacb2b136081715d8b57bae234821/pkgs/applications/editors/vim/plugins/overrides.nix#L1847) plugin for my config to compile.
> 
> Currently, my suspicion is that the `origGrammar` attribute is only present for built-in grammars and the current logic cannot yet deal with its absence (in either my custom grammars or other plugins like the ones provided by the neorg team/`playground`).
> 
> Will produce a MRE as soon as I find the time, in the meantime simply [reverting](https://github.com/obreitwi/dot_nixos/blob/eeda1885df5fb8c769de75d910544fb273c5a348/flake.nix#L122) #344849 solved the issue temporarily for me.

Thank you for linking a config example, it does appear the change is not related to nixvim in any way ( we could tell by the error message and linked change, but it's nice to see a code example). It appears directly related to using the tree-sitter grammars in a non standard way.

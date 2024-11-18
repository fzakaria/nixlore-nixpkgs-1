From: "obreitwi" <obreitwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Bug] Custom tree-sitter grammars broken
Date: Mon, 18 Nov 2024 17:22:48 +0000
Message-ID: <356274.c2483656945@nixpkgs.nixlore.dev>
In-Reply-To: <356274@nixpkgs.nixlore.dev>
References: <356274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356274#issuecomment-2483656945
X-GitHub-Login: obreitwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you try if adding a `neovimUtils.grammarToPlugin` fixes the issue?

Quick update: This had no effect (because effectively `withPlugins` is applying `grammarToPlugin` [anyway](https://github.com/NixOS/nixpkgs/blob/e13831335ff7f0e85f16e8354b2da0edd99af4e6/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix#L39)).
But, while doing so, I dug a little deeper and it appears I am affected by https://github.com/nvim-neorg/nixpkgs-neorg-overlay/issues/10, i.e. grammars not built "the default way" or with an earlier version of `nvim-treesitter` plugin, it seems.

Will check if there is an easy way to add a fallback as the whole logic's ultimate goal seems to be [whether or not to install queries alongside the grammar](https://github.com/obreitwi/nixpkgs/blob/e13831335ff7f0e85f16e8354b2da0edd99af4e6/pkgs/applications/editors/neovim/utils.nix#L210), so there should be room for a (possibly configurable) fallback.

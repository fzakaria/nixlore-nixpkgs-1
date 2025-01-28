From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.repolink-nvim: init at 2023-12-08
Date: Tue, 28 Jan 2025 07:17:59 +0000
Message-ID: <377451.c2618096526@nixpkgs.nixlore.dev>
In-Reply-To: <377451@nixpkgs.nixlore.dev>
References: <377451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377451#issuecomment-2618096526
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the addition. It's always nice to provide a link to the plugin repo in the PR description. Something like:
> Add [repolink.nvim](https://github.com/9seconds/repolink.nvim), a Neovim plugin to create links to repositories.

Also, this plugin seems to rely on `plenary.nvim`.
Hence, you need to add an entry to the `overrides.nix` file for this plugin:
```nix
  repolink-nvim = super.repolink-nvim.overrideAttrs {
    dependencies = [ self.plenary-nvim ];
  };
```

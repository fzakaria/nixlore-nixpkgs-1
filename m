From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NeoVim: LazyVim plugin in :checkhealth, but not loaded
Date: Tue, 04 Jun 2024 06:50:46 +0000
Message-ID: <316733.c2146742508@nixpkgs.nixlore.dev>
In-Reply-To: <316733@nixpkgs.nixlore.dev>
References: <316733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316733#issuecomment-2146742508
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to add your config for LazyVim, as in https://github.com/LazyVim/starter/blob/main/lua/config/lazy.lua.

```lua
require("lazy").setup({
  spec = {
    {
      "LazyVim/LazyVim",
      import = "lazyvim.plugins"
    },
    { import = "plugins" },
  },
  defaults = {
    lazy = false,
  },
  checker = { enabled = false },
  performance = {
    rtp = {
      reset = false,
      disabled_plugins = {
        "gzip",
        "tarPlugin",
        "tohtml",
        "tutor",
        "zipPlugin",
      },
    },
  },
  dev = {
    path = vim.g.lazyPluginPath,
    patterns = { "/" },
    fallback = false,
  },
  install = {
    missing = false,
    colorscheme = { "tokyonight" },
  },
  change_detection = {
    enabled = false,
  },
})
```

You can add the config in `runtime.lua.source`.

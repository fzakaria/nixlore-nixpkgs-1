From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.lze: 0.7.5 -> 0.7.9
Date: Sat, 08 Feb 2025 11:28:15 +0000
Message-ID: <380273.c2645072474@nixpkgs.nixlore.dev>
In-Reply-To: <380273@nixpkgs.nixlore.dev>
References: <380273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380273#issuecomment-2645072474
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sneak peek at the lsp handler useage from the lzextras repo

in the lsp field you can declare a function to run for all lsps that recieves the plugin object, (mostly for lspconfig), or a table of lsp settings which denotes that thing is an lsp, and it makes sure the function ones load first

It also auto populates file types from lspconfig if you dont include any

```lua
require('lze').load {
  {
    "mason.nvim",
    enabled = not catUtils.isNixCats,
    dep_of = { "nvim-lspconfig" },
    load = function(name)
      require("birdee.utils").multi_packadd { name, "mason-lspconfig.nvim" }
      require('mason').setup()
      require('mason-lspconfig').setup { automatic_installation = true, }
    end,
  },
  {
    "nvim-lspconfig",
    for_cat = "general.core",
    on_require = { "lspconfig" },
    lsp = function(plugin)
      require('lspconfig')[plugin.name].setup(vim.tbl_extend("force",{
        capabilities = require('birdee.LSPs.caps_and_attach').get_capabilities(plugin.name),
        on_attach = require('birdee.LSPs.caps_and_attach').on_attach,
      }, plugin.lsp or {}))
    end,
  },
  {
    "lazydev.nvim",
    for_cat = "neonixdev",
    cmd = { "LazyDev" },
    ft = "lua",
    after = function(plugin)
      require('lazydev').setup({
        library = {
          { words = { "uv", "vim%.uv", "vim%.loop" }, path = (nixCats.pawsible({"allPlugins", "start", "luvit-meta"}) or "luvit-meta") .. "/library" },
          { words = { "nixCats" }, path = (nixCats.nixCatsPath or "") .. '/lua' },
        },
      })
    end,
  },
  {
    "lua_ls",
    enabled = nixCats('lua') or nixCats('neonixdev'),
    lsp = {
      settings = {
        Lua = {
          runtime = { version = 'LuaJIT' },
          formatters = {
            ignoreComments = true,
          },
          signatureHelp = { enabled = true },
          diagnostics = {
            globals = { "nixCats", "vim", "make_test" },
            disable = { 'missing-fields' },
          },
          workspace = {
            checkThirdParty = false,
            library = {
              -- '${3rd}/luv/library',
              -- unpack(vim.api.nvim_get_runtime_file('', true)),
            },
          },
          completion = {
            callSnippet = 'Replace',
          },
          telemetry = { enabled = false },
        },
      },
      filetypes = { 'lua' },
    },
  },
  {
    "elixirls",
    for_cat = "elixir",
    lsp = {
      filetypes = { "elixir", "eelixir", "heex", "surface" },
      cmd = { "elixir-ls" },
    }
  },
  {
    "kotlin_language_server",
    for_cat = 'kotlin',
    lsp = {
      settings = {
        kotlin = {
          formatters = {
            ignoreComments = true,
          },
          signatureHelp = { enabled = true },
          workspace = { checkThirdParty = true },
          telemetry = { enabled = false },
        },
      },
      filetypes = { 'kotlin' },
      -- root_pattern = {"settings.gradle", "settings.gradle.kts", 'gradlew', 'mvnw'},
    }
  },
  {
    "jdtls",
    for_cat = 'java',
    lsp = {
      filetypes = { 'java', 'kotlin' },
    }
  },
  {
    "gradle_ls",
    enabled = nixCats('java') or nixCats('kotlin'),
    lsp = {
    }
  },
  {
    "bashls",
    for_cat = "bash",
    lsp = {
    },
  }
}
```

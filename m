From: "friedow" <friedow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vue-typescript-plugin: init at 2.2.0
Date: Fri, 24 Jan 2025 14:24:54 +0000
Message-ID: <374299.c2612655254@nixpkgs.nixlore.dev>
In-Reply-To: <374299@nixpkgs.nixlore.dev>
References: <374299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374299#issuecomment-2612655254
X-GitHub-Login: friedow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you are not using nixvim, here is a snippet how to configure the typescript plugin to work using the `vue-language-server` package:

This is mostly taken from the [vuejs/language-tools](https://github.com/vuejs/language-tools/tree/master) documentation. Pay attention to the location attribute.
```
local vue_language_server_path = '/path/to/@vue/language-server'

local lspconfig = require('lspconfig')

lspconfig.ts_ls.setup {
  init_options = {
    plugins = {
      {
        name = '@vue/typescript-plugin',
        location = '${pkgs-unstable.vue-language-server}/lib/node_modules/@vue/language-server',
        languages = { 'vue' },
      },
    },
  },
  filetypes = { 'typescript', 'javascript', 'javascriptreact', 'typescriptreact', 'vue' },
}

-- No need to set `hybridMode` to `true` as it's the default value
lspconfig.volar.setup {}
```

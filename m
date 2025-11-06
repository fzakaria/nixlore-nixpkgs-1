From: "friedow" <friedow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vue-typescript-plugin: init at 2.2.0
Date: Thu, 06 Nov 2025 09:35:32 +0000
Message-ID: <374299.c3496167548@nixpkgs.nixlore.dev>
In-Reply-To: <374299@nixpkgs.nixlore.dev>
References: <374299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374299#issuecomment-3496167548
X-GitHub-Login: friedow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new correct path would be `${pkgs-unstable.vue-language-server}/lib/language-tools/packages/language-server`.

Updated code to copy paste:
```
local lspconfig = require('lspconfig')

lspconfig.ts_ls.setup {
  init_options = {
    plugins = {
      {
        name = '@vue/typescript-plugin',
        location = '${pkgs-unstable.vue-language-server}/lib/language-tools/packages/language-server',
        languages = { 'vue' },
      },
    },
  },
  filetypes = { 'typescript', 'javascript', 'javascriptreact', 'typescriptreact', 'vue' },
}

lspconfig.volar.setup {}
```

Good catch btw, I gotta go check if I need to fix this in nixvim as well.

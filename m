From: "ryota2357" <ryota2357@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-json-languageserver: migrate from nodePackages
Date: Sat, 05 Jul 2025 12:14:55 +0000
Message-ID: <418336.c3038857295@nixpkgs.nixlore.dev>
In-Reply-To: <418336@nixpkgs.nixlore.dev>
References: <418336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418336#issuecomment-3038857295
X-GitHub-Login: ryota2357
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@davidsierradz 

As I mentioned:

> The official name is `vscode-json-languageserver`, but the hyphenated version vscode-json-language-server is commonly used by other tools (e.g., [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig), [vscode-language-servers-extracted](https://github.com/hrsh7th/vscode-langservers-extracted)).

Due to this, as you know, `vscode-json-languageserver` conflicts with `vscode-langservers-extracted`.

> Should we remove vscode-json-language-server output from vscode-langservers-extracted?

I’m not entirely sure which is preferable, but I believe it’s fine to keep it as is.

`vscode-langservers-extracted` bundles five language servers: `html`, `css`, `json`, `markdown`, and `eslint`. If you need all of them, you should use `vscode-langservers-extracted`. If you only need the JSON server, you can use `vscode-json-languageserver` separately.

Note:
- If removing `vscode-json-languageserver` from `vscode-langservers-extracted`、We also need to remove `css` and `html` (#420715, #422691)
- The [latest release of `vscode-json-languageserver`](https://github.com/hrsh7th/vscode-langservers-extracted/releases/tag/v4.10.0) is May 8, 2024, which is more than 1 year ago.

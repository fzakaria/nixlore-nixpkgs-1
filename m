From: "ryota2357" <ryota2357@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-html-languageserver: init at 1.101.2
Date: Sat, 05 Jul 2025 11:43:23 +0000
Message-ID: <422691.c3038818004@nixpkgs.nixlore.dev>
In-Reply-To: <422691@nixpkgs.nixlore.dev>
References: <422691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422691#issuecomment-3038818004
X-GitHub-Login: ryota2357
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note:

- Declare TypeScript as a runtime dependency for `vscode-html-languageserver`.
  - Applied patch: `add-typescript-deps.patch`
  - Rationale (guess): Upstream is a VS Code monorepo built via a root‑level gulp pipeline, so its own `package.json` probably doesn’t list TypeScript under dependencies.
  - Runtime usage is [extensions/html-language-features/server/src/modes/javascriptSemanticTokens.ts#L7](https://github.com/microsoft/vscode/blob/1.101.2/extensions/html-language-features/server/src/modes/javascriptSemanticTokens.ts#L7)
- The official name is `vscode-html-languageserver`, but the hyphenated version `vscode-html-language-server` is commonly used by other tools (e.g., [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig), [vscode-language-servers-extracted](https://github.com/hrsh7th/vscode-langservers-extracted)).
- We cannot add an installCheck because:
  - The `vscode-html-languageserver` binary does not offer a `--version` (or similar) flag
  - The version field in the upstream [package.json](https://github.com/microsoft/vscode/blame/2901c5ac6db8a986a5666c3af51ff804d05af0d4/extensions/html-language-features/server/package.json#L4) is not maintained, so I use the matching VSCode version instead.

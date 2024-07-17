From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zed Editor package can't use language servers
Date: Wed, 17 Jul 2024 18:57:41 +0000
Message-ID: <309662.c2234031488@nixpkgs.nixlore.dev>
In-Reply-To: <309662@nixpkgs.nixlore.dev>
References: <309662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309662#issuecomment-2234031488
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW for many language servers Zed will first check PATH before trying to download and run its own. Additionally some language servers let you explicitly specify a binary path, which is what I have been doing:
```json

  "lsp": {
    "bash-language-server": {
      "binary":{
        "path": "/etc/profiles/per-user/myself/bin/bash-language-server",
        "arguments": ["start"]
      }
    },
    "clangd": {
      "binary":{
        "path": "/etc/profiles/per-user/myself/bin/clangd",
        "arguments": ["--background-index", "--compile-commands-dir=build"]
      }
    },
    "rust-analyzer": {
      "binary": {
        "path": "/run/current-system/sw/bin/bash",
        "arguments": ["-c", "if [ -e flake.nix ]; then nix develop --command rust-analyzer; else rust-analyzer; fi"]
      }
    },
    "taplo": {
      "binary":{
        "path": "/etc/profiles/per-user/myself/bin/taplo",
        "arguments": ["lsp"]
      }
    },
    "json-language-server": {
      "binary":{
        "path": "/etc/profiles/per-user/myself/bin/vscode-json-languageserver",
        "arguments": ["--stdio"]
      }
    }
  }
```

(the rust-analyzer is a bit hacky but I wanted it to work both for simple projects with no system dependencies and for complex ones with a flake.nix that specifies system deps & stuff)

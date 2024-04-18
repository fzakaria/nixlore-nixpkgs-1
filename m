From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 0.130.7 -> 0.131.6
Date: Thu, 18 Apr 2024 17:54:11 +0000
Message-ID: <304907.c2064748621@nixpkgs.nixlore.dev>
In-Reply-To: <304907@nixpkgs.nixlore.dev>
References: <304907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304907#issuecomment-2064748621
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```json
 "lsp": {
    "bash-language-server": {
      "binary": { // The lazy version - simply copy the output of `which bash-language-server` + necessary arguments
        "path": "/etc/profiles/per-user/myself/bin/bash-language-server",
        "arguments": ["start"]
      }
    },
    "clangd": {
      "binary": { // This way external dependencies get resolved correctly in projects with a flake.nix, but the command will fail in projects without such a file
        "path": "/run/current-system/sw/bin/nix",
        "arguments": ["develop", "--command", "clangd"]
      }
    },
    ...
  }
```
(note that bash-language-server is sadly not actually supported by any extension yet)

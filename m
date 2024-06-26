From: "fidgetingbits" <fidgetingbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-node-client: init at 5.3.0
Date: Wed, 26 Jun 2024 01:50:02 +0000
Message-ID: <317333.c2190379903@nixpkgs.nixlore.dev>
In-Reply-To: <317333@nixpkgs.nixlore.dev>
References: <317333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317333#issuecomment-2190379903
X-GitHub-Login: fidgetingbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, the feedback from matrix was that there isn't any setting/option to prevent the wrapper that's created by buildNpmPackage in this scenario, so still need to overwrite it. I've switch packed to buildNpmPackage and overwritten the wrapper, and it's working with cursorless again.

checkheatlth:
```
Node.js provider (optional) ~
- Node.js: v18.20.2
  
- Nvim node.js host: /nix/store/qkqvjidlp26jb8b8n8z9g58yvmyrkhyj-neovim-0.10.0/bin/nvim-node
- OK Latest "neovim" npm/yarn/pnpm package is installed: 5.1.1-dev.0
```

And

```
❯ ls -l /nix/store/qkqvjidlp26jb8b8n8z9g58yvmyrkhyj-neovim-0.10.0/bin/nvim-node
lrwxrwxrwx - root  1  1月  1970  /nix/store/qkqvjidlp26jb8b8n8z9g58yvmyrkhyj-neovim-0.10.0/bin/nvim-node -> /nix/store/qhrbphp2gnq2s5wajx38hqmwcl21hk69-neovim-node-client-5.1.1-dev.0/bin/neovim-node-host
❯ ls -l /nix/store/qhrbphp2gnq2s5wajx38hqmwcl21hk69-neovim-node-client-5.1.1-dev.0/bin/neovim-node-host
lrwxrwxrwx - root  1  1月  1970  /nix/store/qhrbphp2gnq2s5wajx38hqmwcl21hk69-neovim-node-client-5.1.1-dev.0/bin/neovim-node-host -> ../lib/node_modules/neovim/bin/cli.js
```

So should be good now.

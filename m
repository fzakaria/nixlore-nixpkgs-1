From: "wenjinnn" <wenjinnn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: kulala-ls
Date: Wed, 26 Feb 2025 11:33:05 +0000
Message-ID: <347263.c2684702178@nixpkgs.nixlore.dev>
In-Reply-To: <347263@nixpkgs.nixlore.dev>
References: <347263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347263#issuecomment-2684702178
X-GitHub-Login: wenjinnn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Found a solution in [#385105](https://github.com/NixOS/nixpkgs/pull/385105). Could you review?

LGTM! just tested that out and it worked for me, but unfortunately I don't have the permission to approve it.
FYI, for neovim user, if you want to use kulala-ls before this PR is merged, you can modify the neovim kulala-ls cmd to start it from npx like this, it's a workaround that I'm using:
```lua
      require("lspconfig").kulala_ls.setup({
        cmd = { "npx", "--yes", "--", "@mistweaverco/kulala-ls", "--stdio" },
      })
```

> There's just one problem. When `npm run build` gets run, in a normal environment it **downloads and runs** `tree-sitter-cli`**. We should probably provide a link to `lib.getExe pkgs.tree-sitter` but I do not know how to integrate that into the build process...

I've been stuck here before, and I give it up and using the npx way. Great work!

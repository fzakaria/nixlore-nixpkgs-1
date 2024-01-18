From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.lsp-mode: Add option to compile with plist support
Date: Thu, 18 Jan 2024 23:02:48 +0000
Message-ID: <281707.c1899355772@nixpkgs.nixlore.dev>
In-Reply-To: <281707@nixpkgs.nixlore.dev>
References: <281707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281707#issuecomment-1899355772
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems a bit complicated to me to add a `withPlists` option to just set an environment variable at **build time**.  Its gain does not justify the complexity.

Without this change, users who want to use plist can do this:
```nix
lsp-mode.overrideAttrs (old: { LSP_USE_PLISTS = true; }
```

With this change, users do this instead:
```nix
lsp-mode.override { withPlists = true; }
```

In both cases, they have to set `lsp-use-plists` at **rumtime**.

From: "slotThe" <slotThe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.lsp-mode: Add option to compile with plist support
Date: Thu, 18 Jan 2024 15:22:51 +0000
Message-ID: <281707.c1898687923@nixpkgs.nixlore.dev>
In-Reply-To: <281707@nixpkgs.nixlore.dev>
References: <281707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281707#issuecomment-1898687923
X-GitHub-Login: slotThe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could we just always set `LSP_USE_PLISTS` for simplicity? Is there any disadvantages?

There are no disadvantages that I know of, but setting it all the time will sadly not work either; the way this is set up is supremely weird. Users need to compile lsp-mode with the env var set, but they also have to set (the elisp variable) `lsp-use-plists` (either by still having `LSP_USE_PLISTS=true` in the environment, or doing it manually). Compiling lsp-mode with `LSP_USE_PLISTS` but not doing the second step will cause it to misbehave in creative ways.

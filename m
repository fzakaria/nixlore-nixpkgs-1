From: "ndonfris" <ndonfris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fish-lsp: init at 1.0.7
Date: Wed, 24 Jul 2024 07:17:08 +0000
Message-ID: <320463.c2247082055@nixpkgs.nixlore.dev>
In-Reply-To: <320463@nixpkgs.nixlore.dev>
References: <320463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320463#issuecomment-2247082055
X-GitHub-Login: ndonfris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Howdy!

Just came across this PR. I apologize in advance for not being too familiar
with nix. I really appreciate all the distribution work done here!

Anyways, just thought I should mention some general changes going forward in the
fish-lsp, that look like they'll effect the current solution here.

1. Unrelated to this thread, I refactored the [package.json](https://github.com/ndonfris/fish-lsp/blob/f9fff27b82cf9f4d0b2a6154e57e04ed438d6ba4/package.json#L29) file. The biggest
   change being the use of the [npm-run-all](https://www.npmjs.com/package/npm-run-all) package.

2. I've yet to successfully figure out universal method to distribute the
   tree-sitter-fish.wasm file. Recommendations/improvements to the [installation process](https://github.com/ndonfris/fish-lsp/blob/master/scripts/build-fish-wasm.fish) are always welcome. 

3. The logger file should not be raising output. I'm currently testing fixes for
   server instances with it disabled (`fish_lsp_disabled_handlers logging` or
   `fish-lsp start --disable logging`). The `EACCESS` error is typically a
   result of permission issues. Including `yarn sh:build-logs` in the `buildPhase` might resolve the error message.

These changes mentioned, are on the upstream [master branch](https://github.com/ndonfris/fish-lsp/tree/master), and are open to feedback before
the upcoming release of v1.0.8. 

Thanks again for the time y'all have put into distributing this language server!
Hope y'all have a good day!

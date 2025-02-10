From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level/haskell-packages.nix: llvm 12 -> llvm 15
Date: Mon, 10 Feb 2025 01:32:34 +0000
Message-ID: <379039.c2646734378@nixpkgs.nixlore.dev>
In-Reply-To: <379039@nixpkgs.nixlore.dev>
References: <379039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379039#issuecomment-2646734378
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So what GHC < 9.2 uses the LLVM backend on aarch64-linux and which packages are used by that version? I'd like to know so I can properly test it.

I've just checked and remaining are

- `haskell.compiler.ghcjs810` which does have downstream users, though it's a bit of a second class citizen in CI because we can't build it on Hydra due to output size limitations. We do test `haskell.compiler.ghcjs810.bootGhcjs`.
- elmPackages has various packages which internally use GHC 8.10.
- 9.0.2 is not used a lot, except for bootstrapping other GHCs. I'm planning on dropping it soon since it can be replaced with 8.10.7 for bootstrapping purposes.
- 8.10.7 is still heavily used for bootstrapping other GHC versions. Unfortunately we either need 9.0.2 or 8.10.7 to bootstrap 9.4.*.
- 9.2.4 is used to bootstrap some GHC versions. Can probably be replaced by 9.4.8 or so.

Bootstrapping relations can be seen from `haskell-packages.nix` and `release-haskell.nix` shows some packages we test on the affected versions (see `versionedCompilerJobs`).

Also, note that the GHC configure script checks that the LLVM version is below a certain number, so you'll probably have to patch that somehow.

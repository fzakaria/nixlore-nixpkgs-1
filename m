From: "TravisWhitaker" <TravisWhitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghcWithPackages: more robust searching for dylib to link on macOS
Date: Thu, 05 Jun 2025 11:39:08 +0000
Message-ID: <411741.c2943839666@nixpkgs.nixlore.dev>
In-Reply-To: <411741@nixpkgs.nixlore.dev>
References: <411741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411741#issuecomment-2943839666
X-GitHub-Login: TravisWhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does not seem to work. On aarch64-darwin nixpkgs master, this causes the build for e.g. `haskell.packages.ghc9102.ghcWithPackages (p: [p.vector])` to fail with:

```
       > propagated-build-inputs: Keeping existing link to /nix/store/m47mg4cr0q5hvyn6vha8dfqqp26hw88l-vector-0.13.2.0/nix-support/propagated-build-inputs
       > find: '${pkgroot}/../lib/aarch64-osx-ghc-9.10.2': No such file or directory
```

Reverting this commit solves it.

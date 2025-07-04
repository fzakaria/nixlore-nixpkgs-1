From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.wasi32.libffi
Date: Fri, 04 Jul 2025 06:16:54 +0000
Message-ID: <422305.c3034667277@nixpkgs.nixlore.dev>
In-Reply-To: <422305@nixpkgs.nixlore.dev>
References: <422305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422305#issuecomment-3034667277
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be because emscripten is not included in the build inputs, but naively adding it into there causes an infinite recursion, so there is probably some additional cleverness necessary. I ran into this while trying to build `pkgsCross.wasi32.haskell.packages.ghc912.pretty-simple`

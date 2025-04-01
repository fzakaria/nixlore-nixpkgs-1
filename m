From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cc-wrapper: Warning when passing --target to clang
Date: Tue, 01 Apr 2025 14:28:42 +0000
Message-ID: <395191.c2769573869@nixpkgs.nixlore.dev>
In-Reply-To: <395191@nixpkgs.nixlore.dev>
References: <395191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395191#issuecomment-2769573869
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be clear, GHC (and others) have had trouble (e.g. [#20162](https://gitlab.haskell.org/ghc/ghc/-/issues/20162)) on Rosetta-enabled Darwin platforms as `clang` will produce code for the build platform, which is somewhat hard to predict with multi-architecture executables. Explicitly specifying `--target` is the only reliable way that we have found to eliminate this source of flakiness.

I would recommend that the warning to be dropped and an error introduced in its place when the requested target is incompatible with that which the wrapper expects.

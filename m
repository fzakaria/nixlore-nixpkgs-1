From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenvAdapters.useLibsFrom: consider reverting or changing the interface
Date: Wed, 24 Jan 2024 19:36:40 +0000
Message-ID: <283517.c1908793344@nixpkgs.nixlore.dev>
In-Reply-To: <283517@nixpkgs.nixlore.dev>
References: <283517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283517#issuecomment-1908793344
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dropping `useLibsFrom` (or turning into an unconditional error)  to prevent proliferation of users sounds reasonable.

Silly question: why not use the default compiler and `libstdc++` / `libc++` that comes with it? Skimming through https://github.com/NixOS/nixpkgs/pull/275947 the only broken user I noticed is is a `tensorflow` library that fails to build. It feels like it only needs a few missing `#include` files that could be added without much of the breakage. Is it about right? Or there are other more complex breakages? I can help fixing trivial migration issues and debug more complex breakages (as long as they don't require special hardware).

I'm asking to get the idea what the intended use case of swapping a c++ implementation from under the compiler.

In theory the implementation could be swapped out. In practice I see a bunch of constraints that will probably require quite a bit of engineering:
- picking the right library at link time and runtime: for swap out mechanism to work we need to run (and ideally link as well) against the highest `libstdc++` version in the whole linked closure. `nixpkgs` does not have reasonable tools for that today and if prone to https://trofi.github.io/posts/248-how-do-shared-library-collisions-break.html. Using a single default library is much simpler
- what to swap: in theory `libstdc++` is portable across the compilers, in practice compatibility errors slip into headers as it's not a very frequently exercised path. Do you need to to override both headers and library or just library? Both have different failure modes. Using library matching compiler is a lot simpler
- `libc++` vs `libstdc++` play: do you want to allow `libc++` override against `libstdc++` toolchain or the vice versa?

I'd say both nuts are tough to crack in `nixpkgs`. But maybe a special case could be crafted in a more robust form if we look at a specific failure modes we have. Would it be reasonable to look at those in more detail?

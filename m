From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tinyxxd: init at 1.3.5, use as default xxd
Date: Sat, 17 Aug 2024 01:40:08 +0000
Message-ID: <335277.r2243845345@nixpkgs.nixlore.dev>
In-Reply-To: <335277@nixpkgs.nixlore.dev>
References: <335277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335277#pullrequestreview-2243845345
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I’ve confirmed that this builds and works on `x86_64-darwin` (after rebasing locally on `master` – I recommend basing `staging`‐targeting PRs on `master` when possible, because it makes them easier to test). Since this package is critical to a lot of builds, before merging we should confirm it works on all the other main platforms but also with musl, LLVM, and the static package set.

tinyxxd doesn’t ship the `xxd.1` manual page that the Vim distribution does. I’ll ask upstream about that. (Hopefully that wouldn’t stop it being tiny.)

Also – I want to take a look at the diff between this code and Vim’s `xxd.c`. You talked about VIm being a vulnerability‐prone thing, but, uh, apparently that [also applies](https://github.com/vim/vim/commit/00221487731ea1868c57259c7aa0eb713cd7ade7) to [this tool](https://github.com/vim/vim/commit/67797191e039196128c69ba1538ccaf2a4711323). So I’d like to check if that stuff has been mitigated and if upstream keeps on top of Vim’s changes. (Worst case, we can always just have a separate package that talks Vim’s build system into making us an `xxd` and nothing else. But it’d be nice to share the work here and use this fork, if we can.)

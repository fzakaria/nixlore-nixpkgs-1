From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] root: 6.32.02 -> 6.32.04
Date: Wed, 14 Aug 2024 21:41:38 +0000
Message-ID: <334647.c2289964482@nixpkgs.nixlore.dev>
In-Reply-To: <334647@nixpkgs.nixlore.dev>
References: <334647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334647#issuecomment-2289964482
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That will also be a big help for students that don't have a laptop powerful enough to build all of ROOT.
>
> One thing I'm still trying to figure out, and maybe you have an idea too: what if I have the artifacts from `root.overrideAttrs (old: { cmakeFlags = old.cmakeFlags ++ [ "-Droofit=OFF" ]; })`, can I transfer is also to a different machine without rebuilding ROOT?

Yes, this is a good question. What I do for myself, is I have a "builders" option setup in nix config on my less-powerful machines. It's described in https://nix.dev/manual/nix/2.18/advanced-topics/distributed-builds and will work seamlessly as long as you have a network connection.

If you want to initiate the transfers manually from a builder machine, you could issue something like `nix-build -E 'with import <nixpkgs> {}; root.overrideAttrs (old: { cmakeFlags = old.cmakeFlags ++ [ "-Droofit=OFF" ]; })' -o ./result` and `nix copy --to ssh://mylaptop ./result`.

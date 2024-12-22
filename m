From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pkgs/top-level: make package sets composable
Date: Sun, 22 Dec 2024 15:52:11 +0000
Message-ID: <303849.c2558499795@nixpkgs.nixlore.dev>
In-Reply-To: <303849@nixpkgs.nixlore.dev>
References: <303849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303849#issuecomment-2558499795
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems the libc switch to musl is getting lost, though the -static marker is still present on the package name.

So this is what I expect right now, so this seems good to me. I realized that I didn't update the PR description which was still mentioning an outdated state of how to deal with nested pkgsCross. Scratched the outdated parts now.

Right now, the idea is to make pkgsCross override only those parts that are defined in the systems example. So for `aarch64-multiplatform` the defining feature would be "aarch64 with gnu", thus `pkgsStatic.pkgsCross.aarch64-multiplatform` results in aarch64 + gnu + static.

Edit: So basically "more nested in the attribute path" wins. Consider:

https://github.com/NixOS/nixpkgs/blob/c1d35b1be9f43094433cfdcb140029b57f777e42/lib/systems/examples.nix#L56-L58

This means that aarch64-multiplatform defines both aarch64 **and** gnu, while pkgsStatic defines both static and musl. aarch64 and static don't conflict, so are set irrespective of order. gnu and musl conflict, so the latter wins - your two examples are different.

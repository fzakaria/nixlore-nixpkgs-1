From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pytestCheckHook: prioritise installed modules over source ones in the build directory
Date: Fri, 20 Jun 2025 14:15:59 +0000
Message-ID: <417836.c2991797712@nixpkgs.nixlore.dev>
In-Reply-To: <417836@nixpkgs.nixlore.dev>
References: <417836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417836#issuecomment-2991797712
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `@ofborg` build ...

You have learned something from this? Since this PR targets staging, I can't see how ofborg would be able to reach building those packages and not timeout, if there are many packages to build on the way to these because we target `staging`. I think you should be able to craft a `nix build -L --impure --expr ''` command like before, with an expression that will be evaluated to a list of derivations that get their `pytestCheckHook` replaced.

> This change causes `python3Packages.purl` to fail during `pytestCheckPhase`.

I'm afraid that this is the kind of breakages I was afraid of. Maybe @FRidh will be able to explain this phenomena, and justify the choice of `python -m pytest`. @ShamrockLee Note also that you might want to revert https://github.com/NixOS/nixpkgs/commit/2f7f71ea58687ca173ef6b972027e22e09542437 in this PR too. I'm marking this PR as a draft in the meantime until we have the necessary knowledge to decide what to do.

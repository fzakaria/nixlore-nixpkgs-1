From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Opt-in for running `installCheckPhase` on cross builds
Date: Sun, 21 Jan 2024 11:37:33 +0000
Message-ID: <273110.c1902601604@nixpkgs.nixlore.dev>
In-Reply-To: <273110@nixpkgs.nixlore.dev>
References: <273110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273110#issuecomment-1902601604
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @amjoseph-nixpkgs What is _EBBB_? I

https://github.com/NixOS/rfcs/pull/109#discussion_r858706579

> EBEB = eval build eval build

EBEB = IFD = bad.  EBB(B...) = RFC 92 = good.

> What RFC 92 does not do, is allow you to build that "install check" derivation as part of the `installPhase`

Right, it has to be a "tail call" of the derivation, which is why you can't use it for the `checkPhase`.  It has to be the *last* thing that the derivation does, which is (drum roll...):

> the `installCheckPhase`

---

> Something like the `tests` attribute
> - Not convenient enough

I would say, more specifically: opt-in rather than opt-out.  The `checkPhase` is so successful because you have to go out of your way to make it *not* happen.

The other problem is that most software doesn't install the test vectors into the `--prefix`.  A lot of software even *generates* the test vectors as part of the build process.  So you really need a snapshot of `$NIX_BUILD_TOP` at the end of the `buildPhase`.  That snapshot would be an `inputSrc` of the builder-generated derivation (the "second B" in EBB).


> Unclear how the derivation should be wired into Nix invocations. `tests` attribute does not automatically become a build dependency. If it should happen automatically...

https://github.com/NixOS/nix/issues/7662#issuecomment-1902600295

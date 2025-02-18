From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC >= 9.6 TemplateHaskell doesn't work in pkgsStatic
Date: Tue, 18 Feb 2025 19:00:55 +0000
Message-ID: <275304.c2666661621@nixpkgs.nixlore.dev>
In-Reply-To: <275304@nixpkgs.nixlore.dev>
References: <275304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275304#issuecomment-2666661621
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made big progress with one observation: GHC thinks differently about "cross" than nixpkgs does.

For nixpkgs, just flipping `isStatic = true` is already considered cross, because `hostPlatform != buildPlatform`. But for GHC this would not be cross, yet. For GHC the **triple** must be different to consider it cross.

**GHC only considers `pkgsStatic` cross, because we also switch to musl.**

This can be observed in #383165. With this PR, it's possible to build ...

```
pkgsMusl.pkgsStatic.haskell.packages.native-bignum.ghc96.th-orphans
```

... just fine.

This expression compiles from "musl, shared libs" to "musl, static libs", so is not considered cross by GHC. Thus hadrian builds iserv and the internal-interpreter and whatnot... Template Haskell compiles fine.

Now, after fixing #383165, we have multiple options here:
- We could just call it a day and build static haskell stuff on `pkgsMusl.pkgsStatic`... - I don't particularly like this option, because (a) nobody knows about it and (b) musl should just be an implementation detail. Maybe we can build static haskell stuff on FreeBSD or Darwin in the future?
- We could switch `pkgsStatic` back to glibc and fix #196329. Tbh: I don't think this is going to fly, that ship has sailed a long time ago. Also I tried, and we'd need to fix even more stuff first. Probably way more.
- We could try to bootstrap `pkgsStatic`'s GHC on Linux from a musl-built compiler. This would solve it nicely.

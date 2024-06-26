From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tests.haskell: prevent unnecessary rebuilds
Date: Wed, 26 Jun 2024 02:58:59 +0000
Message-ID: <320572.c2190451044@nixpkgs.nixlore.dev>
In-Reply-To: <320572@nixpkgs.nixlore.dev>
References: <320572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320572#issuecomment-2190451044
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. What is `tests.haskell.cabalSdist.assumptionLocalHasDirectReference` actually testing?

A non-essential property of the way Haskell derivations are put together. If the assumption is broken, that suggests that the test may need to be updated, specifically because the more relevant test `localHasNoDirectReference` may succeed even if `buildFromCabalSdist` becomes a no-op by mistake.



> 1. The `builtins.unsafeDiscardOutputDependency` appears to be load bearing there, and there's no documentation of that function that I can find. What's going on there?!

It turns off the implicit behavior that Nix will build the outputs of a `.drv` if you refer to it like that. It's a performance optimization, and not really load bearing. It just makes it so that you're not substituting many unnecessary gigabytes.
Can't find the right phrasing right now, so an issue it is
- https://github.com/NixOS/nix/issues/10965



> 2\. Why adding the `default.nix` file back in caused the test to pass.

The test just treats `${./local}` as a constant. In any test, if you change a single constant literal to a different value, you can expect it to fail. Take for example `assert 1 == 1;`; change one of the integer literals, and then it fails.
This is so obvious that I guess you might feel offended. Of course it's not obvious in this case, because the literals are in different files, and they don't even look the same, so how could you know.
-  `./.` in `generated.nix`
- `./local` in the test

Both refer to the same thing. I just didn't communicate my intent.

From: "doyougnu" <doyougnu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsCross.ghcjs.haskell: entropy package throws error
Date: Wed, 28 Aug 2024 19:10:03 +0000
Message-ID: <337996.c2316070904@nixpkgs.nixlore.dev>
In-Reply-To: <337996@nixpkgs.nixlore.dev>
References: <337996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337996#issuecomment-2316070904
X-GitHub-Login: doyougnu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a non-issue actually. 

We see the error in the build logs because `stderr` is not captured [here](https://github.com/haskell/entropy/blob/5d0c71ef2b95b2f6314fbb6a24be7bb39dba99bb/Setup.hs#L23). _That_ there is an error is actually expected. `checkRDRAND` is working properly, RDRAND is not supported on JS so it _should_ induce this error. Then this result is passed to the next check `checkGetRandom` which _is_ supported on JS and will properly set `LocalBuildInfo` for Cabal.

So the actually issue is simply that the error is not captured by the code and we are observing it in the logs even though its benign.

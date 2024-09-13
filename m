From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "e2fsprogs: build fuse2fs on darwin"
Date: Fri, 13 Sep 2024 21:08:36 +0000
Message-ID: <339412.c2350213625@nixpkgs.nixlore.dev>
In-Reply-To: <339412@nixpkgs.nixlore.dev>
References: <339412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339412#issuecomment-2350213625
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the problem is that because of the `xar` change, `e2fsprogs` is now an indirect dependency of `ld64`. Any change to `e2fsprogs` would rebuild the entire world on Darwin, and therefore needs to go to `staging`. @reckenrode plans to make `ld64` use a stripped‐down `xar` in his upcoming SDK rework. That will happen for the next `staging` cycle in a couple of weeks, so unfortunately there’s nothing we can really do to speed that up.

The only thing I can think that we could do in the interim is to add a default‐on flag to `e2fsprogs` conditionalizing the FUSE stuff, and make sure it’s turned off by the `xar` in the `stdenv` bootstrap. If done carefully this will ensure that there are no mass rebuilds, but it will be somewhat ugly and get blown away by the next `staging` cycle.

Work that would be good for the future but wouldn’t immediately solve this would be to build the macFUSE stubs from source, perhaps even reusing the same derivation that is used for `libfuse` on Linux, to remove the `xar` dependency.

Sorry about this unfortunate collision of changes…

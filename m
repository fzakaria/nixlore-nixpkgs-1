From: "KoHcoJlb" <KoHcoJlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "e2fsprogs: build fuse2fs on darwin"
Date: Sat, 14 Sep 2024 13:13:02 +0000
Message-ID: <339412.c2350987207@nixpkgs.nixlore.dev>
In-Reply-To: <339412@nixpkgs.nixlore.dev>
References: <339412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339412#issuecomment-2350987207
X-GitHub-Login: KoHcoJlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I see now, because `stdenv` now depends on `xar`/`e2fsprogs` any changes to them would cause mass rebuild thus need to go to staging.

So after `stdenv` is decoupled from `e2fsprogs` should I resubmit my original PR?
Also, if I'm not missing anything, original loop would remain (`e2fsprogs` -> `macfuse-stubs` -> `xar` -> `e2fsprogs`) which would need to be fixed separately by using `xarMinimal` in `macfuse-stubs` or building them from source.
Is this something taken care of as part of `xarMinimal` refactor or should I submit PR for this as well?

In the meantime I'll try to look into building `macfuse-stubs` from source, maybe I will submit PR for that too.
By the way will changes to `macfuse-stubs` cause mass rebuild?

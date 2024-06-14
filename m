From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: hedgedoc (when patched in patchPhase)
Date: Fri, 14 Jun 2024 22:13:15 +0000
Message-ID: <319853.c2168827975@nixpkgs.nixlore.dev>
In-Reply-To: <319853@nixpkgs.nixlore.dev>
References: <319853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319853#issuecomment-2168827975
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This was bisected... to a glibc update!

This is most likely a false positive and caused by some other side effect we cannot easily fix.

> I suspect the Yarn cache is stuck on some sort of old state, and rebuilding it is not possible, making the entire package effectively irreproducible.

That is likely caused by whatever you are doing in prePatch. I think we would need to add explicit support for that to work by moving the parts in the let in and making use of finalAttrs.

Since the packaging right now is a bit sketchy, I would rather try to fix that and use the standard tooling which would likely also improve the patch-ability situation.

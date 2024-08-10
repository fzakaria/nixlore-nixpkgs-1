From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] anki: 24.06.2 -> 24.06.3, rust 1.80 fix
Date: Sat, 10 Aug 2024 12:58:15 +0000
Message-ID: <333602.c2281616485@nixpkgs.nixlore.dev>
In-Reply-To: <333602@nixpkgs.nixlore.dev>
References: <333602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333602#issuecomment-2281616485
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did the Cargo.lock really not change at all for 24.06.3?

Yes, there's only a handful of patches between 24.06.2 and 24.06.3
```
$ git diff 24.06.2..24.06.3 Cargo.lock
<empty>
```
> Since we already vendor the Cargo.lock, we don’t need to also have a patch for it. You can just add ln -sf ${./Cargo.lock} Cargo.lock to postPatch.

Hmm, good point, but I prefer the patch for two reasons:
 - copying the Cargo.lock from the repo would mean nix build won't catch if we later forget to update the Cargo.lock in the repo whereas the patch will fail the build and will have to be removed on next update
 - having the patch proves we only updated "time" compared with upstream (but I guess we have that info from the diff of Cargo.lock within our repo as well, so that's not a really good argument)

If you think it's better to re-use our Cargo.lock as you suggest I'll update the patch.

> failing test

I've tried locally and that particular test passes whatever I do :/ it only runs in 0.02s on a fairly old laptop so I doubt my theory that something took over a second, unless there was some hiccup somewhere that froze everything for a while...

From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `tests.fetchgit.fetchTags`
Date: Sat, 21 Jun 2025 18:05:00 +0000
Message-ID: <412967.c2993702081@nixpkgs.nixlore.dev>
In-Reply-To: <412967@nixpkgs.nixlore.dev>
References: <412967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412967#issuecomment-2993702081
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks [@me-and](https://github.com/me-and) [@philiptaron](https://github.com/philiptaron), and sorry for the delayed response. The test fix LGTM, but can someone explain why this test didn't fail in our earlier PR tests? I don't understand how the failure could be intermittent.

My best guess is either (a) GitHub changed its behaviour, or (b) you got (un)lucky: if the test succeeds once, then unless you run it explicitly with `--check`, Nix will see that it already has a build in the store with the expected hash, so won't try again.

The failure's going to be intermittent simply because it's relying on external non-deterministic behaviour. It looks like GitHub will sometimes serve different pack files for separate `git clone` operations, presumably they're load balancing to different git servers which have ended up with different local pack layouts. 

There's a `make_deterministic_repo` function in `nix-prefetch-git` that tries to rearrange the pack files to avoid this problem, but evidently there's something about this change that means it's not successfully making the `.git` directory deterministic. I expect that can be fixed, but I'm not sure what that fix would look like.

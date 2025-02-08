From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: replace substituteAll with replaceVars (the end)
Date: Sat, 08 Feb 2025 10:20:30 +0000
Message-ID: <376800.c2644822333@nixpkgs.nixlore.dev>
In-Reply-To: <376800@nixpkgs.nixlore.dev>
References: <376800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376800#issuecomment-2644822333
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added a commit to fix replaceVars. This actually required fixing stdenv's `substitute`, which just ignored anything where the pattern matched the replacement, which imho is unreasonable.

Edit: This is not going to work... still thinking about it.

Since I'm now rebuilding all of stdenv anyway, I also rebased on staging instead of a merge-base. This allowed me to deal with https://github.com/NixOS/nixpkgs/pull/376800#issuecomment-2619934470 right now, plus we already have https://github.com/NixOS/nixpkgs/pull/377017 as well, so no lua/luajit problems anymore.

But yeah, now I'm rebuilding stdenv to verify the tests pass and then run `build-replace-vars` again. Only when that's done, I can go ahead and fix everything that the previous test didn't reveal. Putting on draft until that's done.

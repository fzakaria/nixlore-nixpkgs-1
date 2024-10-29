From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pnpm: 9.12.1 -> 9.12.2
Date: Tue, 29 Oct 2024 13:40:07 +0000
Message-ID: <349093.c2444265793@nixpkgs.nixlore.dev>
In-Reply-To: <349093@nixpkgs.nixlore.dev>
References: <349093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349093#issuecomment-2444265793
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is why pnpm.fetchDeps should never have been merged. Imagine thousands of packages using it and a change like this quickly becomes unsustainable.
Somebody urgently needs to write a different FOD fetcher, simiilar to the one for npm, whose hash doesn't change upon version bumps.

Until we don't have that many pnpm packages (currently there are about 50), mass hash changes  are not the end of the world if it only happens 1 or 2 times in a year.

Package update PRs that use `pnpm.fetchDeps` get a merge conflict, so most likely the PR author will regenerate the hash. From what I've seen it didn't cause that big of an issue and was dealt with by active PR authors.

Hovewer package init PRs won't get merge conflicts and we need to hunt these down and notify the author, this is where we could've done better. Searching for `pnpm.fetchDeps` or even `pnpm` in nixpkgs/pulls is not sufficient. With a tool that could properly search in PR diffs, this could've been mitigated (at least in nixpkgs and not in nur or other projects relying on this). Do we have anything like that for searching PR diffs?


> Alternatively, can we ask upstream to commit to not breaking the hashes outside of major version bumps? And write a CI test for upstream that ensures this?

Exactly, this should've been only released in the next major version.

> One more thing: we may need a release note for this, as it's somehow breaking.

Mostly for people using `pnpm.fetchDeps` outside of nixpkgs, this will be very helpful. Can someone make a PR? I won't have the time for that in the near future.

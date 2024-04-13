From: "blakesmith" <blakesmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gotosocial: 0.14.2 -> 0.15.0
Date: Sat, 13 Apr 2024 11:54:04 +0000
Message-ID: <303321.c2053624745@nixpkgs.nixlore.dev>
In-Reply-To: <303321@nixpkgs.nixlore.dev>
References: <303321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303321#issuecomment-2053624745
X-GitHub-Login: blakesmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like our gotosocial friends upstream have seen the same sporadic test suite failures due to in-memory sqlite. See: https://github.com/superseriousbusiness/gotosocial/issues/2774#issuecomment-2053618888.

I wonder if there's a way we can configure the tests to use a temporary persistent sqlite db on the filesystem (instead of in-memory). This would also run the same way it would run in production via `PRAGMA journal_mode=WAL`, which is better at handling concurrent readers / writers. The test suite [supports testing via a persistent postgres instance](https://github.com/superseriousbusiness/gotosocial/blob/main/CONTRIBUTING.md#postgres), so this should theoretically be possible!

That being said, I'm going to:
1. Rerun `ofborg` checks for now. It would be nice to get to 0.15, since this is not a real failure in the package that needs fixing.
2. Investigate possible ways to run the test suite in a way that more accurately represents how the code will run when in production. It would be nice to not have this issue continue cropping up during package updates.
3. (Maybe): See if there are other ways to make the tests run more reliably with sqlite in-memory.

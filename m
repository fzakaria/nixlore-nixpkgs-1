From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snx-rs: 2.2.3 -> 2.9.0
Date: Mon, 27 Jan 2025 06:36:37 +0000
Message-ID: <376344.c2614948904@nixpkgs.nixlore.dev>
In-Reply-To: <376344@nixpkgs.nixlore.dev>
References: <376344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376344#issuecomment-2614948904
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> TBH, that can be accomplished just as well with a squash merge, so I don't see a strong incentive to make people squash the history themselves, especially given that it's then harder for others to see what changed since they last reviewed.

True, but it has disadvantages that, IMO, heavily outweigh its usefulness:
1. This puts the responsibility to the committers to perform another check before merging and carefully think whether squashing the commits makes sense for each PR.
2. This prevents separate meaningful commits when it really makes sense: PRs with changes different from simple updates. Again, the committers must spend more time reviewing each PR.
3. One cannot separate the update to the maintainer list from the update to a package.

Personally, I prefer to make the job of committers as easy as possible, and put the responsibility of preparing the PR to an ideal state to each contributor.

The only real disadvantage I see here is, as you point out, that the diff for the previous reviewers gets mangled. But here we are usually not reviewing "program" code spanning multiple source files, but "only" one "configuration" file which would get modified anyway, so unless you review the specific new commits separately, you will see that the entire file has changed, anyway.

From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchYarnBerryDeps: init
Date: Tue, 22 Apr 2025 00:15:02 +0000
Message-ID: <399404.c2819753117@nixpkgs.nixlore.dev>
In-Reply-To: <399404@nixpkgs.nixlore.dev>
References: <399404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399404#issuecomment-2819753117
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Isn't there a yarn command to add missing hashes or am I imagining things? I would prefer that over maintaining an extra hashes file.

Yarn berry does not store the hashes for some kinds of dependencies (e.g. platform-specific dependencies). This is by design: https://github.com/yarnpkg/berry/issues/6759
Their reasoning for this is that the local cache files (which are meant to be checked in and distributed over git) for these dependencies are ignored and the platform-specific dependencies are re-fetched on each user's computer, however this does not help us in terms of assuring the fixed-output-derivation abuse stays sane (it must never succeed to build with a different output hash for a specific lockfile, but should complain about which exact download did not produce the expected hash).

That's why there is the command `yarn-berry-fetcher missing-hashes /path/to/lockfile` (from `yarn-berry_X.yarn-berry-fetcher`) which will calculate and print the missing hashes (in prettified, key-sorted JSON). When hashes are missing from the lockfile, `fetchYarnBerryDeps` will nope out and tell you to add a berryMissingHashes. The error message could be improved a bit to point to `yarn-berry-fetcher missing-hashes`.


Unrelated note:
The patches are basically patching yarn to add back functionality that yarn v1 had behind the `--offline` flag. Maybe we can even get a `--offline` flag upstream with most of the changes, except our handling for reading git dependencies from their respective checkouts.

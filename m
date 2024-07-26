From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pygogo: drop
Date: Fri, 26 Jul 2024 14:02:45 +0000
Message-ID: <329989.r2201945086@nixpkgs.nixlore.dev>
In-Reply-To: <329989@nixpkgs.nixlore.dev>
References: <329989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329989#pullrequestreview-2201945086
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

nose3 is worse than our nose, as it doesn’t support Python 3.12 at all and has disabled tests on 3.11, so this isn’t really an improvement. I see that upstream moved to nose3, but that’s after the release this bumps to (and involves no code changes, so our nose should continue to work anyway, I think).

This package seems to have been basically abandoned after 2021, has no reverse dependencies in tree, and clearly no active maintainer. It apparently has [only ~9 reverse dependencies on PyPI](https://www.wheelodex.org/projects/pygogo/rdepends/) (4 of which are by the author of this library), and only one of those reverse dependencies has been updated in the last few years. I think we should drop it instead; it will be easy to add back into the tree if anyone wants to package something that depends on it or if it starts being actively maintained again.

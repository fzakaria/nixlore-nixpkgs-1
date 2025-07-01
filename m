From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Vulkan 1.4.313
Date: Tue, 01 Jul 2025 10:08:41 +0000
Message-ID: <404696.c3023149366@nixpkgs.nixlore.dev>
In-Reply-To: <404696@nixpkgs.nixlore.dev>
References: <404696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404696#issuecomment-3023149366
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm wondering if we can find a way to keep an eye on this and related packages so we notice such regressions quicker. Note that we shouldn't block merging on these bindings since maintenance has been spotty (if I recall correctly), but it would be nice if we could immediately contact upstream about any issues.

As a generic solution, I would like to work towards grouping rebuilds differently. The total number is nice to know for hydra, but useless for review purposes. But if we let CI spit out a list of:
- immediately touched packages
- direct reverse dependencies of those
- other transitive reverse dependencies

Then we could more reasonably run tests for 1 and 2 on these PRs.

I think the 2nd step might not be too hard, but it needs the first step first... and that's not too easy, yet. Not a short-term solution.

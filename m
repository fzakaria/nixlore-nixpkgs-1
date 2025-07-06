From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: Add commit conventions for reverts
Date: Sun, 06 Jul 2025 19:49:52 +0000
Message-ID: <422793.c3042415239@nixpkgs.nixlore.dev>
In-Reply-To: <422793@nixpkgs.nixlore.dev>
References: <422793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422793#issuecomment-3042415239
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In my experience it's much more common to have conflicts to fix when reverting than cherry-picking to stable, so there'd be a lot more false positives.

Hm. To clarify: When the check-cherry-pick job "complains" about a diff between the original commit and the cherry-picked commit... that's **not** a false-positive. It's the **intended output**! This goal of this job is to be able to only review the diff between original and cherry-pick commits - and **not** having to review the full commit again.

The same holds true for reverts. Even though they might have similar reports more often instead of staying silent - it would allow to review the diff between original commit and revert - and only judging whether the merge conflicts (or other required changes) were handled correctly. For bigger commits, that's the only sane way, I think.

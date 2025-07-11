From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PR-based workflow for periodic merges
Date: Fri, 11 Jul 2025 15:42:50 +0000
Message-ID: <424345.c3062796627@nixpkgs.nixlore.dev>
In-Reply-To: <424345@nixpkgs.nixlore.dev>
References: <424345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424345#issuecomment-3062796627
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's an upstream issue in the action we use for the merge: https://github.com/devmasx/merge-branch/issues/25

Seems like this action would not be able to do that, because it's based on GHA API calls - not actually checking out the branches and merging them via `git`.

So, to do this, we'd need to roll our own here, based on actually running `git`.

In https://github.com/NixOS/ofborg/pull/708#issuecomment-3062404603, @sternenseemann mentions that `git` has a different idea about merge conflicts than GitHub via its API. I wonder whether manually doing the merge via CLI would also help some cases that fail to merge automatically currently, but actually come back clean when doing via `git` directly? Not sure whether those also happen for the periodic merges.

Would there be any value to run `treefmt` after the merge? Aka does it happen that a merge is clean, but formatting needs to be fixed afterwards?

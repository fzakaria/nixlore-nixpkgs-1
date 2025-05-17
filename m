From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/eval/release-checks: init
Date: Sat, 17 May 2025 20:31:18 +0000
Message-ID: <406825.c2888572325@nixpkgs.nixlore.dev>
In-Reply-To: <406825@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825#issuecomment-2888572325
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah! So the issue is that the `get-merge-commit` jobs got different merge commits, which obviously will fail.

Oh wow, I'm glad we're hitting this now and not after merge...

... does this mean we effectively need to put both into the same workflow, because otherwise they are not guaranteed to have the same merge commit?

If that's the case, then we might consider splitting the `tag` job before. Or at least make this a priority afterwards, otherwise we'll have 8 expensive jobs running after each undraft for no good reason, imho.

> I guess we need to store the merge commit used for the first one, but I guess there's a chance that won't even exist by the time the second job runs?

I assume that the merge commit exists as long as the workflow is running. Although I'm not sure whether the merge commit is actually available across workflows. Maybe it's effectively the same merge commit, but with a different hash, because it's recreated for every workflow with a slightly different timestamp?

Although that wouldn't explain the failure of the purity check that we apparently had.

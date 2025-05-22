From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/eval/release-checks: init
Date: Thu, 22 May 2025 19:29:25 +0000
Message-ID: <406825.c2902344883@nixpkgs.nixlore.dev>
In-Reply-To: <406825@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825#issuecomment-2902344883
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The `get-merge-commit` workflow has increased massively in complexity. I feel like this took a wrong turn after the latest discovery, that different workflows for a single event are not guaranteed to run on the same merge commit (which still puzzles me).
> 
> Right, but I think this _is_ a desirable change for consistency, mainly avoiding weird results in the kind of conditions we just observed. I’d be willing to split it into a separate PR. WDYT?

I'm hoping to go into a different direction instead, but that's currently only an idea and not fully sketched out, yet:
- Currently, we skip all jobs when there is a merge conflict. This is unfortunate, because we're missing opportunity to provide feedback. We could just return a different `targetSha` in this case - the merge-base of the head and target branches. This would also allow to run all the comparisons and give 99% correct feedback. The missing 1% is not a concern, because when the merge conflicts are resolved, CI runs again anyway.
- With this, the get-merge-commit part doesn't need to be in a separate job / workflow anymore. It can become just a regular step, because there is no "skipped" case that we need to consider anymore (this is the main reason why this is a separate job). This saves quite a few jobs and also cleans up the output in the check list.
- I just merged #372475, which means that the workflows don't react to `edited` events anymore. IIUC, this means that we don't need the special error cases in get-merge-commit anymore: The "PR is not open anymore" would only happen for edits anyway. This means that we might be able to go back to the GitHub special branch `refs/pull/xxx/merge` in the checkout action, which would reduce complexity massively.

If we go this way, then there is no other get-merge-commit workflow / job to wait on, so the artifact idea won't work. However, I think that's not really a problem - we just need to make sure that different workflows don't depend on each other like we tried here.

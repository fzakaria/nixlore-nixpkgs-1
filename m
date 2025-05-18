From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/eval/release-checks: init
Date: Sun, 18 May 2025 14:44:59 +0000
Message-ID: <406825.c2889030491@nixpkgs.nixlore.dev>
In-Reply-To: <406825@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825#issuecomment-2889030491
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `get-merge-commit` workflow has increased massively in complexity. I feel like this took a wrong turn after the latest discovery, that different workflows for a single event are not guaranteed to run on the same merge commit (which still puzzles me).

Knowing this, we should just not run those in different workflows anymore. But I think with https://github.com/NixOS/nixpkgs/pull/406825#issuecomment-2888576975, we might not need to anyway. I have thought about this a bit more, and it's quite simple in theory:
- We know that outpaths on master belong to a state that passes the purity test.
- If any path-to-nixpkgs dependency sneaks in, an outpath will change (this is what the purity test is based on).
- Thus, this will cause an added or changed attribute after comparison.
- It's therefore enough to check those added/changed attributes against a different nixpkgs path. There is no way they can turn bad without changing.

For the big majority of PRs, with only a handful of changed attributes, this will make the purity test take a few seconds maximum. Think about it, with the current approach we are comparing 70k attributes per PR, although only 1 (or none!) might have changed.

Once this is not a big check anymore, we can move it into the main eval workflow. The effect of running on undrafting can thus be ignored for now. Yes, this has consequences: We need to run this *after* the comparison, which is exactly what I had opposed earlier, because of start-to-finish time for nixpkgs-review. But that's not a problem, if it doesn't take long. It will take much longer on staging, when you cause many rebuilds - but also you're not going to use nixpkgs-review there anyway.

With how eval is currently set up, we'd need to:
- Run the matrix of 4x jobs for main eval.
- Run the process job to combine and compare.
- Run the release-checks job, but possibly on a matrix of 4x jobs as well, otherwise it would take *really* long on staging.

Running an extra 4x mini jobs, which only re-eval a single package in the extreme case on master seems like waste, though.

Thus, I am currently working on my idea mentioned in https://github.com/NixOS/nixpkgs/pull/406825#issuecomment-2883157778, namely switching up the order of "combine" and "compare". The new workflow would look like this:
- Run the matrix of 4x jobs for main eval.
- In those 4x jobs, download the intermediate results from the master branch for the current system.
- In those 4x jobs, do the diff for added, removed, changed and upload it.
- In process / tag do the combine and the remaining pieces of comparison.

This has a few benefits, because we'll be able to eventually get rid of a whole job (process), but also we could add the purity release-check into those 4x jobs for eval as well - the numbers for which attributes to run the check would already be known.

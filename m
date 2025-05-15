From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/eval/release-checks: init
Date: Thu, 15 May 2025 09:25:20 +0000
Message-ID: <406825.c2883157778@nixpkgs.nixlore.dev>
In-Reply-To: <406825@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825#issuecomment-2883157778
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @wolfgangwalther I don't know what your long-term plans are, but I think merge-queues would solve some issues. i.e. we would always have the store paths computed ahead of merging to master and than not run any CI on the master branch

I'm not sure, yet, how merge-queues could avoid running eval on master. We need the comparison against master to set the correct labels and request reviewers, so we can't wait for the merge-queue there.

I do have some other ideas around optimizing eval, which are independent of whether that's in a merge-queue or not. For example, we currently do (1) eval all outpaths, (2) combine the big results from each system, (3) run a diff on the total set. 2 and 3 take longer than they need to, because they operate on such big files. If we do a diff of eval-ed paths for each system - and then only combine the results, this should be much faster there. Also, I'd like to give the `process` job of eval a "head start", aka it should start running when the *first* outpaths job is done. It can then setup the repo, download nix, build it's tools already - and then wait for the other outpaths jobs to finish to download their artifacts. This would save some start-to-finish time, because the jobs are partly overlapping.

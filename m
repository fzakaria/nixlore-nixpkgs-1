From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/eval/release-checks: init
Date: Thu, 15 May 2025 09:37:03 +0000
Message-ID: <406825.c2883191184@nixpkgs.nixlore.dev>
In-Reply-To: <406825@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825#issuecomment-2883191184
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'm not sure, yet, how merge-queues could avoid running eval on master. We need the comparison against master to set the correct labels and request reviewers, so we can't wait for themerge-queue there.
> 
> The merge-queue would compute the comparison before the commits are pushed to master. So you don't need to wait for the comparison to happen because it already happened before the commits are visible in the master branch.

Ah, I see what you mean. So basically the target evaluation would still be there to compare against - but it would appear together with the merge-queue commit on the master branch. This saves eval runs on master, because not every commit is eval-ed, and it reduces delays. Nice. Much better than my other ideas I had about reducing the number of commits we need to eval for master, which were along the lines of workflow-dispatch-stuff...

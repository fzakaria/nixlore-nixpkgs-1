From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Workflow "Label PR" fails for old PRs ("Artifact has expired")
Date: Sat, 14 Jun 2025 17:31:25 +0000
Message-ID: <416719.c2972898136@nixpkgs.nixlore.dev>
In-Reply-To: <416719@nixpkgs.nixlore.dev>
References: <416719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416719#issuecomment-2972898136
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If we switch to labelling in a scheduled run, then the run won't have been triggered by the PR and won't show up in status checks.

Right, that's important to consider. That rules out any "fail loudly" option, because nobody would hear the job failing.

> In that scenario, it seems reasonable to attempt to get eval results for all the recently updated PRs, but fail quietly if the artifact no longer exists.
> 
> This also seems reasonable in the interim, while labelling is still triggered by PR events.
> 
> I'm also fine with temporarily dropping the auto-labelling of "approved by maintainer" if it makes an interim solution simpler.

The simpler interim solution would certainly be to just fail silently and not do any of the approvals labeling in this case. The "still label approvals, but not maintainer-approvals" would be more work. With the pre-created-map idea floating around, I'll opt for the simpler solution for now - to at least not get failed jobs in PRs.

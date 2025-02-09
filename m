From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replacing ofBorg with GitHub Actions
Date: Sun, 09 Feb 2025 10:50:14 +0000
Message-ID: <355847.c2646173357@nixpkgs.nixlore.dev>
In-Reply-To: <355847@nixpkgs.nixlore.dev>
References: <355847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355847#issuecomment-2646173357
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can anyone help me please understand [this eval error](https://github.com/NixOS/nixpkgs/actions/runs/13220072711/job/36904111878?pr=380485):

The eval error regarding "target run id" is this:
- We eval the PR branch and then compare this against the PR's target branch (the branch it is merged into).
- To do the comparison, we look for a previous CI run on the target branch - and we do so on the exact commit that GHA created the temporary merge commit on.
- If on this commit GHA didn't succeed - for example due to the flaky stuff mentioned in https://github.com/NixOS/nixpkgs/issues/355847#issuecomment-2646159627, then we can't get the results to compare against - and thus we error out.

When you force push your PR, GHA will create a new temporary merge commit. If something has happened on the target branch already, this might then be based off of a different commit on the target branch - one where CI was passing, thus fixing CI for you.

So the failure you are seeing is essentially a cascaded effect of GHA flakiness...

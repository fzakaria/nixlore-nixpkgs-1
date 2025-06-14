From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Workflow "Label PR" fails for old PRs ("Artifact has expired")
Date: Sat, 14 Jun 2025 16:12:52 +0000
Message-ID: <416719.c2972852378@nixpkgs.nixlore.dev>
In-Reply-To: <416719@nixpkgs.nixlore.dev>
References: <416719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416719#issuecomment-2972852378
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The only way to do that reliably would be to close & re-open the PR via API. Similar to how it's done when the base branch is changed. This will cause CI to re-run entirely from the latest master branch.
> 
> Would that be acceptable? Or too much noise?

It would happen on every update to a PR more than 90 days old. Any simple comment, adding a label or so - would cause a re-run of Eval. That's bad.

So maybe the better way is to keep changing the `12.approvals` labels in this case, but just give up on doing anything about the `12.approved-by: package-maintainer` label. That's the only reason why we need eval results.

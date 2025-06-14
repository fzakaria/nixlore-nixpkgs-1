From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Workflow "Label PR" fails for old PRs ("Artifact has expired")
Date: Sat, 14 Jun 2025 16:04:29 +0000
Message-ID: <416719.c2972848744@nixpkgs.nixlore.dev>
In-Reply-To: <416719@nixpkgs.nixlore.dev>
References: <416719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416719#issuecomment-2972848744
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd say after 90 days it makes sense to re-run eval, could actually be considered a feature in itself.

If we just re-run the same workflow, it will use a new merge commit, so test against the updated base branch. But it will not take the latest workflow files. So we'll be running an outdated workflow. This can potentially lead to problems. For example during the transition of Eval -> PR workflow in #415006.

The only way to do that reliably would be to close & re-open the PR via API. Similar to how it's done when the base branch is changed. This will cause CI to re-run entirely from the latest master branch.

Would that be acceptable? Or too much noise?

The alternatives would be to either:
- fail silently, in non-blocking way. This means approval labels would not be set (ugh).
- fail loudly, which forces somebody to take action. Could be a rebase or anything. Annoying if the PR is actually good.

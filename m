From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval/compare: manage the "by: package-maintainer" label
Date: Fri, 16 May 2025 19:20:23 +0000
Message-ID: <407465.c2887506218@nixpkgs.nixlore.dev>
In-Reply-To: <407465@nixpkgs.nixlore.dev>
References: <407465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407465#issuecomment-2887506218
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I went through the existing PRs with this label a bit and I think this is mostly used for single-package-PRs created by the maintainer.

So my suggestion is this:
- If the author is the **only** maintainer to be pinged in this PR we add the label
- We don't remove the label.

This allows adding the label in other cases as well, because it's not fully managed by eval. At the same time, when the author is the only maintainer, it's unlikely that the PR will change in a way that the label is not relevant anymore, so the auto-removal would not be needed.

This errs on the side of caution, not applying it to too many cases.

WDYT?

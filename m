From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/eval: run when base branch changed
Date: Thu, 22 May 2025 19:12:44 +0000
Message-ID: <372475.c2902291454@nixpkgs.nixlore.dev>
In-Reply-To: <372475@nixpkgs.nixlore.dev>
References: <372475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372475#issuecomment-2902291454
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR in it's current state solves two problems:
- Editing titles and descriptions of PRs currently trigger new jobs,
- Changing the base branch of a PR without pushing a rebase does not trigger a new Eval run

Compared to my previous implementation this is nicely isolated in a single file and not overly complex. The only slightly odd thing is, that when you change the base branch of a PR, CI will close and immediately open it again. Since changing the base branch is a rather rare event, compared to editing titles and descriptions, I think this compromise is well worth it.

Since there was no objection to this approach, I will go ahead with it.

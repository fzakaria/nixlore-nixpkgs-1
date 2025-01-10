From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/eval: add eval summary before requesting reviewers
Date: Fri, 10 Jan 2025 18:29:38 +0000
Message-ID: <371528.c2583508366@nixpkgs.nixlore.dev>
In-Reply-To: <371528@nixpkgs.nixlore.dev>
References: <371528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371528#issuecomment-2583508366
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How about [continue-on-error](https://docs.github.com/en/actions/writing-workflows/workflow-syntax-for-github-actions#jobsjob_idstepscontinue-on-error)

That would still make the tag job itself green in that case. If we instead split the review request itself from "preparing the list of maintainers", we could put the condition "if more than 10 reviewers" into a GHA `if: ...` - this would give us a skipped visual appearance for that case.

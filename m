From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/eval: run when base branch changed
Date: Sat, 10 May 2025 16:42:09 +0000
Message-ID: <372475.c2869009374@nixpkgs.nixlore.dev>
In-Reply-To: <372475@nixpkgs.nixlore.dev>
References: <372475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372475#issuecomment-2869009374
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed this to a much simpler approach: Whenever a pull request is edited we run a custom workflow. This runs its only job only when the edited event was caused by a change of the base branch. If that's the case, the job closes and re-opens the PR. This will trigger an entirely new CI run.

Advantages:
- The knowledge about "base branch changed -> edited -> complications" is all central in one file only.
- Other workflows don't need to consider this at all, it's built-in for them, when they use the default `pull_request_target`.
- This only ever kicks in, when the base branch is really changed and leaves a minimum of traces otherwise (only single skipped job when editing the title of a PR etc.)
- No duplicated jobs as in the solution before.

Test run was here:
https://github.com/wolfgangwalther/nixpkgs/pull/638

From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/eval: run when base branch changed
Date: Mon, 13 Jan 2025 18:49:06 +0000
Message-ID: <372475.r2547496428@nixpkgs.nixlore.dev>
In-Reply-To: <372475@nixpkgs.nixlore.dev>
References: <372475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372475#pullrequestreview-2547496428
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reviewed it for now. Clever! Though also rather messy :sweat_smile:, so I'm a bit undecided whether we should have this.

Advantages:
- Doesn't run CI when PR title/body is changed.
  - Less resource usage
  - No more waiting for CI in such cases.

Disadvantages:
- Temporarily messy and potentially confusing CI results in the rare case of changing the base branch
- Duplicated parts in the workflows
- More complexity

Based on that, and unless I'm missing anything, I don't feel inclined to have this. Instead it would be best for GitHub to address https://github.com/orgs/community/discussions/64119 so that we don't need such a workaround, I've made a comment about that in https://github.com/NixOS/foundation/issues/25#issuecomment-2587934225.

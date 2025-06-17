From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] workflow/labels: fix approved-by-maintainer label
Date: Tue, 17 Jun 2025 11:07:00 +0000
Message-ID: <417463.c2979931843@nixpkgs.nixlore.dev>
In-Reply-To: <417463@nixpkgs.nixlore.dev>
References: <417463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417463#issuecomment-2979931843
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * I ran a manual dispatch for **24 hours** to fix the PRs that were wrongly labeled since yesterday

Hm. This makes me wonder if we should be validating _how big_ the range is, in addition to the existing "is number" validation.

Maybe it'd also be useful to split the `workflow_dispatch` input into `start` and `end`, or `range` and `until` (with `range` defaulting to `1` and `until` defaulting to `"now"`)? That way we could manually run the workflow against an older range of PRs if needed.

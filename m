From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ci/request-reviews: request reviewers 1-by-1
Date: Sun, 05 Jan 2025 12:20:41 +0000
Message-ID: <370857.c2571607108@nixpkgs.nixlore.dev>
In-Reply-To: <370857@nixpkgs.nixlore.dev>
References: <370857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370857#issuecomment-2571607108
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I probably broke something about preventing mass-pings with code owners

Not related to code-owners, it [pinged all the maintainers](https://github.com/NixOS/nixpkgs/actions/runs/12619183511/job/35163591595) when changing the target branch without proper rebasing. So the result is kind of the same as with the old code-owners.

This didn't come up before, because the request would just fail with more than 15 reviewers. The 1-by-1 approach in this PR works around that limit.

A quick fix is to add the same limit that ofborg had to limit the number of reviewers added at the same time. I am working on it.

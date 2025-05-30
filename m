From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/manual-nixpkgs: build nixpkgs on staging and stable branches
Date: Fri, 30 May 2025 19:12:06 +0000
Message-ID: <412102.c2923266105@nixpkgs.nixlore.dev>
In-Reply-To: <412102@nixpkgs.nixlore.dev>
References: <412102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412102#issuecomment-2923266105
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I propose to build the docs based on the pinned nixpkgs instance from `ci/pinned-nixpkgs.json` for both CI and the local dev shell.

This would also resolve the occasional spurious CI failures that happens when a PR fails to build the the docs, because the commit it is targeting happens to have an issue with some transitive dependency.

I trust PRs that _actually_ change the docs infrastructure or transitives of the docs (rather than just docs content) would still trigger a build on the PR's `refs/pull/<>/merge`, rather than the pinned nixpkgs?

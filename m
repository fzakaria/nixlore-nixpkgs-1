From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Workflow "Label PR" fails for old PRs ("Artifact has expired")
Date: Sat, 14 Jun 2025 16:40:57 +0000
Message-ID: <416719.c2972864678@nixpkgs.nixlore.dev>
In-Reply-To: <416719@nixpkgs.nixlore.dev>
References: <416719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416719#issuecomment-2972864678
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we switch to labelling in a scheduled run, then the run won't have been triggered by the PR and won't show up in status checks.

In that scenario, it seems reasonable to attempt to get eval results for all the recently updated PRs, but fail quietly if the artifact no longer exists.

---

This also seems reasonable in the interim, while labelling is still triggered by PR events.

I'm also fine with temporarily dropping the auto-labelling of "approved by maintainer" if it makes an interim solution simpler.

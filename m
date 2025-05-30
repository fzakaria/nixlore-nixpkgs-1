From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/manual-nixpkgs: build nixpkgs on staging and stable branches
Date: Fri, 30 May 2025 20:13:12 +0000
Message-ID: <412102.c2923388504@nixpkgs.nixlore.dev>
In-Reply-To: <412102@nixpkgs.nixlore.dev>
References: <412102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412102#issuecomment-2923388504
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe I underestimated the risk. If that part breaks, we will only notice after updating the pinned nixpkgs. But hydra will be broken before already.

I guess it'd be picked up by anyone running `nixpkgs-review`, but not everyone does that.

`nixpkgs-review` would also run into the same false-positives this is trying to solve, although at least it wouldn't show as a failing status check.

I guess we need to consider _why_ the docs has its own CI job, beyond the usual eval + build jobs that run for _other_ packages piked up by the eval "comparison" artifact. Is it to prevent breakage to the core of the docs? Or is it primarily to ensure _content_ changes are valid?

If it's the latter, then I think this PR is still conceptually sound.

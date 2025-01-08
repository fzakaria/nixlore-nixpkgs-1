From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.{fetchCargoVendor,importCargoLock}: support lockfile v4 escaping
Date: Wed, 08 Jan 2025 15:44:20 +0000
Message-ID: <371795.c2577997898@nixpkgs.nixlore.dev>
In-Reply-To: <371795@nixpkgs.nixlore.dev>
References: <371795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371795#issuecomment-2577997898
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We’ve had a lot of occurrences in the past where a problematic number of rebuilds was merged into `staging-next` to avoid delays. Those rebuilds slow down `staging` cycles which contributes to delaying other changes, and they often increase the number of regressions that have to be dealt with. That’s why we strengthened the note to ask in the Matrix room before merging any large‐rebuild PR to `staging-next` that doesn’t fix builds. (FWIW, my understanding is that the Hydra bottlenecks are mostly related to job count rather than build time or number of downstream dependencies.)

I think no harm done in this case but I’m letting you know so that you can coordinate on Matrix for next time. Evaluations of `staging-next` are only triggered manually too, so not coordinating can result in more wasted builds.

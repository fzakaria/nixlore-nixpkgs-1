From: "bmillwood" <bmillwood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jaxlib: update cudaSupport hash
Date: Mon, 21 Oct 2024 14:17:52 +0000
Message-ID: <348883.c2426821205@nixpkgs.nixlore.dev>
In-Reply-To: <348883@nixpkgs.nixlore.dev>
References: <348883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348883#issuecomment-2426821205
X-GitHub-Login: bmillwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, what should I target?

The full doc is [here](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions) but the short version is that you target `master`, then once that's merged, you copy the PR to `release-24.05`, which (AIUI) Hydra will then update `nixos-24.05` to include when CI is happy.

That said, whether this PR is a good idea or not depends on the nature of the nondeterminism, right? If it's the case that some builds get hash A and some get hash B, then switching the hash from A to B doesn't really solve anything -- you'll break as many people as you fix. On the other hand, from reading the other thread, maybe it's something like: there's an external dependency that changes over time, so the hash that everyone gets keeps changing, but at least it's the same hash for everyone? In which case this PR doesn't fully solve the problem but at least buys us more time?

In the meantime, do you already know how to use a nixpkgs branch / set up a local package so that you can work around this problem yourself even if it isn't merged (yet)?

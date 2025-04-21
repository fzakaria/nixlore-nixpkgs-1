From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] cmake: 3.31.7 -> 4.1.1
Date: Mon, 21 Apr 2025 20:05:57 +0000
Message-ID: <394444.c2819395810@nixpkgs.nixlore.dev>
In-Reply-To: <394444@nixpkgs.nixlore.dev>
References: <394444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394444#issuecomment-2819395810
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IMO it is the best approach. How can I reproduce/check which packages may fail due to incompatibility with cmake 4? I discovered only two of them and already fixed them in this PR.

Realistically the easy ways to detect the big issues are:

1. Build entire system configurations with this change, or at least substantial packages with large dependency trees – which will take a rather long time, since throwing away `cmake` means you’ll be building a huge number of things from scratch.

2. Get this merged into `staging`, wait for `staging-next` to be cut, and then check [the reports](https://malob.github.io/nix-review-tools-reports/) to see packages break in real time, ordered by how many downstream users they block. Then fixes go to `staging-next`. (We only merge `staging-next` into `master` once the level of regressions looks acceptable, so users don’t immediately experience the issues the report flags up.)

We tend to do a mixture of both for large changes like this – some basic smoke testing for (1), though usually not as thorough as building entire configurations, and then switching to a reactive fixes mode for (2). (Joining the [Staging room](https://matrix.to/#/#staging:nixos.org) on Matrix helps coordinate the latter.)

That said, I think this is in an okay state to land as long as we can build `stdenv` on all platforms; we pretty much expect more things to break than can reasonably be addressed prior to merge, but we also expect that the effort of fixing each individual instance will generally be low, and I think you’ve done a sufficient amount of work on the actual version bump and smoke testing this. I’m not sure if the Linux `stdenv` uses CMake, but Darwin does because of LLVM; I can spin up a build to test the latter if needed.

From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] poco: add checkPhase
Date: Tue, 18 Mar 2025 21:34:20 +0000
Message-ID: <390150.c2734787902@nixpkgs.nixlore.dev>
In-Reply-To: <390150@nixpkgs.nixlore.dev>
References: <390150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390150#issuecomment-2734787902
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some open questions, that I would love some input on:

- There can be more effort to get more of the test suite running (for example via `nixosTests`. My current thinking is, that it is way better to get some tests running than to get none running
- Darwin does not have a sandbox in the same way than linux does, this leads to a different set of tests failing on both platforms. [My understanding is, that there has recently been a breakthrough in understanding how the nix sandbox can be enabled on darwin, but is not yet merged](https://github.com/NixOS/nix/pull/12570). Since I do not know when this will land, I wanted to get started with the current set of failing tests. However, should I just be disabling the superset of failing tests on both platforms and be done with it, or is it preferred to to have this separated as it is now?

@afh: Regarding `projectm-sdl-cpp` - yes, quite possibly, I wouldn't want to burden this pull request with that. I would also be glad if someone else did this.

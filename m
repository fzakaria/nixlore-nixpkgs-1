From: "GZGavinZhao" <GZGavinZhao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] rocmPackages: extend ISA compatibility
Date: Fri, 29 Mar 2024 23:12:41 +0000
Message-ID: <298388.c2027812775@nixpkgs.nixlore.dev>
In-Reply-To: <298388@nixpkgs.nixlore.dev>
References: <298388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298388#issuecomment-2027812775
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sure, no problem. I am running it now.

Thank you so much!

> I think my suggestion of using nix eval was not that good, because you only get very minimal output that way.

No worries, I found out that nixpkgs reads my config file in `~/.config/nixpkgs/config.nix`, so I was able to put a dict with `rocmSupport = true;` there and run `nix-build -A llama-cpp` normally ;)

> That comment makes me think that if we have questions about what ISAs to target, we could also consider contacting someone at AMD and asking.

I think `nixpkgs` is close to, if not already at, the optimal configuration of which ISAs to target (defined in `clr.gpuTargets`). My personal impressions is that most people who have trouble with non-officially supported ISAs are those on RDNA1 and RDNA2 (`gfx101*` and `gfx103*`), so that's the main target audience of this PR (which includes me :D). In general, when we have doubts, we can reference the LLVM documentation for the different ISA architectures and figure out the greatest common denominator, which is what this PR is doing.

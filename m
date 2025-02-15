From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] poco: 1.13.3 -> 1.14.1
Date: Sat, 15 Feb 2025 17:41:57 +0000
Message-ID: <369312.c2661020237@nixpkgs.nixlore.dev>
In-Reply-To: <369312@nixpkgs.nixlore.dev>
References: <369312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369312#issuecomment-2661020237
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've looked into the build failures from pothos, and found two problems:
* I'ts not using c++17 to build, which fails because poco 1.14 requires it. Enabling that gets the build further, until it fails again because [this 5 (!) year old upstream fix](https://github.com/pothosware/PothosBlocks/commit/6ea83d86ca6ad8be83bab4f2d46afeb68690d652#diff-c83b83e00ac990aae05b79ab07233780e4827130fcc357266d46edfb504f317f) does not seem to be part of the release we use

That is kind of a shame, as this concrete error is probably easy to fix, and upstream already has some fixes. However, the upstream project looks quite dormant, so I don't have high hopes for an upstream fix. [Even though, I've opened a bug there about the issue](https://github.com/pothosware/PothosBlocks/issues/80)

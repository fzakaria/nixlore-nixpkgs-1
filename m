From: "GZGavinZhao" <GZGavinZhao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Wed, 01 Jan 2025 02:29:17 +0000
Message-ID: <367695.c2566811154@nixpkgs.nixlore.dev>
In-Reply-To: <367695@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#issuecomment-2566811154
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CK compiles fine for `gfx1030` (`.#rocmPackages_6.gfx1030.composable_kernel`) so I didn't have to do anything :eyes: 

I'm now just working on two things related to CK:
1. I'm currently compiling CK against the entirety of `clr.gpuTargets` to verify that the final derivation size is small enough to get rid of the 2-stage splitting trick. Obviously this is a long build and it's still ongoing :sweat_smile: Hopefully tomorrow I can get back whether we need to keep the 2-stage split.
2. Stretch goal: compiling CK against RDNA1 GPUs (for our case, it's `gfx1010` and `gfx1012` in `clr.gpuTargets`) requires some patches and still fails on some tests (ROCm/composable_kernel#775), so while (1) is still compiling I'm debugging those failures. Currently there are only 4/98 tests failing so perhaps that barely crosses the threshold to add `gfx1010` and `gfx1012` to the target list for CK as well.

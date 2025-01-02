From: "GZGavinZhao" <GZGavinZhao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Thu, 02 Jan 2025 02:08:57 +0000
Message-ID: <367695.c2567226792@nixpkgs.nixlore.dev>
In-Reply-To: <367695@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#issuecomment-2567226792
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you link your WIP I can set it off on a box with more RAM. Unsure if that's ok for hydra even if the build passes.

@LunNova Just build as-is with `gpuTargets` set to `clr.gpuTargets` minus `gfx1010` and `gfx1012`. I only added two patches for RDNA1 that don't affect other architectures.

Also is the `codegen` step really necessary? The codegen adds about 4200 jobs to the build (without it I have <300). I think removing it (at least in this PR) would make the building situation, both for packagers and for Hydra, much easier.

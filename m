From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alvr: build from source
Date: Thu, 08 Aug 2024 20:14:42 +0000
Message-ID: <308097.c2276579470@nixpkgs.nixlore.dev>
In-Reply-To: <308097@nixpkgs.nixlore.dev>
References: <308097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308097#issuecomment-2276579470
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > About this, cudatoolkit might be needed for that to work. Maybe adding it as a dependency (if cudaSupport is enabled) could fix this? Wivrn [needs it](https://github.com/NixOS/nixpkgs/pull/316975/files#diff-0b0f2e2eaf79f3668b729c443bdee7d508318ed400fe5659c324434bca9fccb5R120), so this might be the case on ALVR too
> 
> Thanks, this is a good pointer. Sadly, no luck yet.
> 
> ALVR seemingly does not use CUDA directly, only through ffmpeg. They compile their ffmpeg [with some special flags](https://github.com/alvr-org/ALVR/blob/0f42522e881a5d81a93806c2990e3a0d6ca0989b/alvr/xtask/src/dependencies.rs#L254-L264), which I tried to apply to the derivation:
> Attempt to fix CUDA
> 
> but I'm still getting the same error when using the hardware encoder 😔

Will probably add CUDA support to our FFmpeg in the next few weeks.

> As long as we don't figure out how to make NVENC work, I would be in favor of keeping an AppImage-based `alvr-bin` as an option (in addition to the source based package). I am willing to be added as a maintainer of that, in the sense that I can test basic functionality of version bumps with my PC + headset.

The newer versions don't ship as AppImage anymore, so you would need to base it on the binary release or the flatpak, which both most likely just need some patchelf-ing.

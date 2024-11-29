From: "pjungkamp" <pjungkamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsi686Linux.vpl-gpu-rt
Date: Fri, 29 Nov 2024 14:24:59 +0000
Message-ID: <359086.c2507920789@nixpkgs.nixlore.dev>
In-Reply-To: <359086@nixpkgs.nixlore.dev>
References: <359086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359086#issuecomment-2507920789
X-GitHub-Login: pjungkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the `MediaSDK` README and repository structure it seems pretty clear that this comment is only a remnant copied from the old README. See https://github.com/Intel-Media-SDK/MediaSDK/tree/master?tab=readme-ov-file#id17

It seems like the `vpl-gpu-rt` is stripped down version of `MediaSDK`. The `ipp` code is was barely changed at all. You can even find the same bug/typo in both repositories. (E**e**code - E**n**code)
- https://github.com/Intel-Media-SDK/MediaSDK/blob/master/contrib/ipp/src/pjenchuffls.c#L176
- https://github.com/intel/vpl-gpu-rt/blob/main/contrib/ipp/src/pjenchuffls.c#L176

I hope Intel will dedicate some time to make `vpl-gpu-rt` usable on non-x86_64 platforms, so that other architectures (aarch64/riscv) can utilize the QSV capabilities of dedicated Intel GPUs.

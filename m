From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Wed, 01 Jan 2025 15:42:25 +0000
Message-ID: <367695.c2567055037@nixpkgs.nixlore.dev>
In-Reply-To: <367695@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#issuecomment-2567055037
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One thing I'd note is that PyTorch is still not released with v6.3 -> v6.3 is not rigorously tested. Therefore, that issue might just get fixed by AMD engineers once it pops out on the PyTorch test suite as they upgrade the ROCm version.

I'd typically be uncomfortable merging this with a present but undiagnosed memory corruption issue. Without knowing the cause it could impact more than training with pytorch and that's just my best reproducer and it's the sort of issue that can cause hard to debug inconsistent errors downstream :fearful:  
Plausibly this situation is a bit different since most ROCm 6 dependent end-user-facing projects are fully broken on unstable.

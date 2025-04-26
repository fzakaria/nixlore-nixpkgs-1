From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mangohud: fix cross build
Date: Sat, 26 Apr 2025 18:04:51 +0000
Message-ID: <401554.c2832492116@nixpkgs.nixlore.dev>
In-Reply-To: <401554@nixpkgs.nixlore.dev>
References: <401554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401554#issuecomment-2832492116
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, that sounds frustrating :disappointed:.

What's the second issue now? I'm reluctant adding hwloc without fully understanding why it fixes the first issue. How'd you determine that https://github.com/flightlessmango/MangoHud/blob/dc309505247e0cc18218c15e32f034131f96fe12/src/nvidia.cpp#L130-L138 calls a function from hwloc?

From what I understand nvml is part of the nvidia drivers, and not hwloc. It looks like hwloc has a header file named nvml.h, but it doesn't declare the functions used by mangohud, and just looks like a hwloc-specific wrapper over nvml.

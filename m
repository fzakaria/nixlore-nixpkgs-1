From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodejs cross compiling for raspberry pi armv6l
Date: Thu, 18 Jul 2024 12:53:27 +0000
Message-ID: <319036.c2236422835@nixpkgs.nixlore.dev>
In-Reply-To: <319036@nixpkgs.nixlore.dev>
References: <319036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319036#issuecomment-2236422835
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I experimented with this a bit yesterday and I think setting `gcc.arch = "armv6kz"` alone should be enough for Node.js (though I also had `gcc.fpu = "vfpv2"` set so I can’t say that with 100% confidence). Note that Node.js needs `yield` instructions that are not available for `armv6` and require at least `armv6k` (see https://redd.it/144sh53). According to [Raspberry Pi specifications on the Wikipedia article](https://en.wikipedia.org/wiki/Raspberry_Pi#Specifications), it is ARMv6Z (K implied as far as I understand). See also https://reviews.llvm.org/D14568 and https://github.com/nodejs/node/issues/44357.

W.r.t. your comment https://github.com/NixOS/nixpkgs/pull/327778#issuecomment-2236365814 (i.e. building Node.js for pkgsCross.raspberryPi with updated gcc arch/fpu), use #327653. The current Node.js derivation always cross-compiles, but that doesn’t work well for platforms with different bitness (e.g. AArch64 to AArch32). The PR in question makes it so that we don’t cross-compile and instead use an emulator when we need to run a few tools built for the host platform.

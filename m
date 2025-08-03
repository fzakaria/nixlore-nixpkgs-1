From: "peterwaller-arm" <peterwaller-arm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_{20,21,git}.compiler-rt: no fmv on aarch64 without libc
Date: Sun, 03 Aug 2025 11:15:17 +0000
Message-ID: <409265.c3148349776@nixpkgs.nixlore.dev>
In-Reply-To: <409265@nixpkgs.nixlore.dev>
References: <409265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409265#issuecomment-3148349776
X-GitHub-Login: peterwaller-arm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit message and conditioning aren't quite right.

We want FMV (Function MultiVersioning) to work on aarch64. Where it doesn't work is in the no-libc compiler-rt, where linux features are unavailable. The original patch meant that the linux build of compiler-rt does have FMV switched on; only if `linux` was not defined (for a freestanding build) then it would it be turned off.

For a bit of background, FMV is machinery which enables having multiple versions of functions targeting different architectural features, and to have the best version selected at runtime. But to do this it needs libc available so it can interrogate the kernel to discover which features are available.

The problem is that we're trying to build a compiler-rt without libc available, so we need to condition on this -- it should only apply for `compiler-rt-no-libc`. `compiler-rt-libc` can leave FMV in tact.

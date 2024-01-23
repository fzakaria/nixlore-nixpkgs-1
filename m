From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] cudaPackages: enable cross-compilation (take two)
Date: Tue, 23 Jan 2024 03:55:19 +0000
Message-ID: <279952.c1905249364@nixpkgs.nixlore.dev>
In-Reply-To: <279952@nixpkgs.nixlore.dev>
References: <279952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279952#issuecomment-1905249364
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yannham current blockers are these:

Building `cuda_nvcc` will fail because the order of the outputs matters, and `lib` should not come after `static` as it will move all the libraries out of the `static` output and into the `lib` output, causing an empty `static` output and a build failure: https://github.com/NixOS/nixpkgs/pull/279952#discussion_r1462692606

Fixing that error (either by commenting it out temporarily or inserting `lib` in the correct position) leads to a new build error when trying to compile `legacyPackages.x86_64-linux.pkgsCross.aarch64-multiplatform.cudaPackages.saxpy` -- `cuda_nvcc` from the Jetson (`linux-aarch64` is the NVIDIA redist arch name) tarball being built on `x86_64-linux` fails to link against the `libgcc` and `libc++` libraries from the `buildPackages` compiler (as expected). However, I have no idea why it's trying to do that.

Unclear whether we're sourcing compilers from the correct package sets in https://github.com/NixOS/nixpkgs/pull/279952#discussion_r1462692708 and https://github.com/NixOS/nixpkgs/pull/279952#discussion_r1462693479.

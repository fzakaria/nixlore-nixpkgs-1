From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] OneAPI Packages
Date: Wed, 22 Jan 2025 19:55:54 +0000
Message-ID: <367722.c2608142162@nixpkgs.nixlore.dev>
In-Reply-To: <367722@nixpkgs.nixlore.dev>
References: <367722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367722#issuecomment-2608142162
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would love to see this happen. Will this include oneAPI runtime for CPU-only OpenCL? Looked at list of packages above, but cannot see one. Looking for something like this one – https://aur.archlinux.org/packages/intel-opencl-runtime – unless I'm not aware and this is already possible. What I looked at, is that intel-ocl works only on older CPUs (got Core Ultra, so no luck) and intel-compute-runtime only for GPUs (both integrated and discrete), and the CPU-only driver is distributed separately (https://www.intel.com/content/www/us/en/developer/articles/tool/opencl-drivers.html#cpu-section), but I cannot get it to show up on my machine.

While it isn't a part of a toolkit mentioned above, it falls under the "oneAPI" branding. It seems there is not shell option for the new opencl runtime, so .deb or .rpm packages need to be used. I found out the link for the newest deb package: https://apt.repos.intel.com/oneapi/pool/main/intel-oneapi-runtime-opencl-2025.0.4-1519_amd64.deb
But packaging a deb package needs some understanding of the underlying structure, which I am still trying to familiarize with! And example is the [MKL](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/mk/mkl/package.nix) package (and how it is [packaged in Arch](https://gitlab.archlinux.org/archlinux/packaging/packages/intel-oneapi-mkl/-/blob/main/PKGBUILD)). This doesn't mean that the opencl runtime will be the same, but it can happen.
According to the AUR link you sent, it depends on the basetoolkit, which needs to be provided for the runtime to work! While the whole basekit is probably not needed, it does not specify which packages are needed tho...

But I can add it to the list above, and maybe it can be tackled in the future!

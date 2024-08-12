From: "yboettcher" <yboettcher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensycl: 0.9.4 -> 24.10.0
Date: Mon, 12 Aug 2024 13:37:07 +0000
Message-ID: <295845.c2284018474@nixpkgs.nixlore.dev>
In-Reply-To: <295845@nixpkgs.nixlore.dev>
References: <295845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295845#issuecomment-2284018474
X-GitHub-Login: yboettcher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had another go at the fetchcontent problems by patching the cmake files to just use find_program for the llvm-spirv-translator and supplying the patched translator (similar for the opencl headers). That worked, but I still could not get the opencl backend to build. It appears that adaptivecpp uses some symbols from the opencl-clhpp header that don't exist in the clhpp version provided by nixpkgs. It appears that the last update to the nixpkgs clhpp was 3 years ago, while a git blame on the clhpp repository for the symbol in question shows that it was added some time last year.
Due to the outdated version of clhpp in nixpkgs, I would disable the opencl backend for now. As for testing: I can only test the rocm and host backend. I cannot test cuda.

I also noticed that the "generic" workflow of acpp does not work with hip on nix, but I currently have no idea why. When I instruct acpp to compile for a specific hip architecture, it works. If I rely on their jit, it does not. The openmp backend works in both cases.

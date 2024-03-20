From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] cudaPackages: enable cross-compilation (take two)
Date: Wed, 20 Mar 2024 11:25:34 +0000
Message-ID: <279952.c2009346013@nixpkgs.nixlore.dev>
In-Reply-To: <279952@nixpkgs.nixlore.dev>
References: <279952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279952#issuecomment-2009346013
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Likely for ease of implementation, NVCC is used as a way to inject dependencies on setup hooks. If that's the case, it falls apart when cross-compiling, as our setup hooks need to be able to run on the build platform rather than the host/target.

This just has to do with the fact that `cuda_nvcc` (if it's ever to work) should actually depend on two `src`s: one  for the host platform (`bin/nvcc`, `cicc`, `ptxas`, etc) and one from the target platform (`.a`, `.so`). 

Since we'll always be taking `nvcc` and `setupCudaHook` from the `pkgsBuildHost` slice, it'll have the executables for the build platform and the libraries for the host platform

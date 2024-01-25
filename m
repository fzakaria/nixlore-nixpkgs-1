From: "breakds" <breakds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `jaxlibWithCuda` on 23.11 does not use CUDA
Date: Thu, 25 Jan 2024 00:06:13 +0000
Message-ID: <282184.c1909127165@nixpkgs.nixlore.dev>
In-Reply-To: <282184@nixpkgs.nixlore.dev>
References: <282184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282184#issuecomment-1909127165
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> based on the version of the inputted cudaPackages/cudaPackagesGoogle instead of hardcoding

Sounds good. Still, for the upstream releases, cuda11 = cuda 11.8, cuda12 = cuda 12.2. The minor version is still important here and should be checked.

> Fixing the source build will be its own adventure. I suspect we're just missing some kind of flag that changed in upstream's build process.

Agree. It probably requires setting a development environment and build incrementally with `bazel` to investigate. Blindly update flag and build the whole package again from scratch is quite inefficient ...

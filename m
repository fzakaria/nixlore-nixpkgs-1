From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `jaxlibWithCuda` on 23.11 does not use CUDA
Date: Wed, 24 Jan 2024 23:39:34 +0000
Message-ID: <282184.c1909104440@nixpkgs.nixlore.dev>
In-Reply-To: <282184@nixpkgs.nixlore.dev>
References: <282184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282184#issuecomment-1909104440
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I propose that we template the "cudaXX" strings in 
https://github.com/NixOS/nixpkgs/blob/8916302f6b5b3e4c17f3a0f53210d8683d1c7c98/pkgs/development/python-modules/jaxlib/bin.nix#L121-L141
based on the version of the inputted `cudaPackages`/`cudaPackagesGoogle` instead of hardcoding. That will prevent this kind of issue in the future. It's worth noting that upstream releases builds for both cuda11 and cuda12, so we're in luck there. Unfortunately I'm of minimal use in terms of submitting PRs until https://github.com/nix-community/nixGL/issues/157 is resolved.

This reminds me that we should also migrate jaxlib-bin to use the redist packages at some point.

Fixing the source build will be its own adventure. I suspect we're just missing some kind of flag that changed in upstream's build process.

From: "petrkozorezov" <petrkozorezov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Sun, 16 Mar 2025 17:19:25 +0000
Message-ID: <367695.c2727550189@nixpkgs.nixlore.dev>
In-Reply-To: <367695@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#issuecomment-2727550189
X-GitHub-Login: petrkozorezov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I tried to compile this PR on my computer, but I run a situation when OOM kills the build and I don't know how fix it because builder incorrectly overrides NIX_BUILD_CORES.
> 
> The logic in CK should only ever reduce NIX_BUILD_CORES. Try setting `--cores` lower, try `--jobs 1`.
> 
> It's defined here:
> 
> https://github.com/NixOS/nixpkgs/blob/121e7d4769ae71a4b1fc79666875c8d0b7e3fcec/pkgs/development/rocm-modules/6/composable_kernel/default.nix#L174-L189

I managed to run it, and saw clang eats up to 15Gb each process. 🙈

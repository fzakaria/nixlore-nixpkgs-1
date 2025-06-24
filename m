From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.triton: 3.1.0 -> 3.3.1
Date: Tue, 24 Jun 2025 22:01:06 +0000
Message-ID: <414862.c3002009572@nixpkgs.nixlore.dev>
In-Reply-To: <414862@nixpkgs.nixlore.dev>
References: <414862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414862#issuecomment-3002009572
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GaetanLepage thanks for the draft!
> 
> Since my modifications became relatively substantial (and it is awkward to comment on files outside of this PR), I opened a PR based on yours in #419179. Happy to close in favor of yours or vice versa, up to you.
> 
> mlir errors are often caused by a mismatch between triton and the llvm version it expects [here](https://github.com/triton-lang/triton/blob/main/cmake/llvm-hash.txt) (replace `main` with the version, e.g. https://github.com/triton-lang/triton/blob/v3.3.1/cmake/llvm-hash.txt for this version). I've added a comment above the source as a reminder to bump `triton-llvm` with `triton`.
> 
> The version of `triton-llvm` can be found [here](https://github.com/llvm/llvm-project/blob/main/cmake/Modules/LLVMVersion.cmake), again, replacing `main` with the version (here, https://github.com/llvm/llvm-project/blob/a66376b0dc3b2ea8a84fda26faca287980986f78/cmake/Modules/LLVMVersion.cmake). I've updated the outdated comments in `triton-llvm` to reflect this.
> 
> Lastly, the patch `0004-nvidia-allow-static-ptxas-path.patch` needs to be updated and the patch `0001-setup.py-introduce-TRITON_OFFLINE_BUILD.patch` which you disabled in a comment can be safely removed as it's in upstream already ([triton-lang/triton#4414](https://github.com/triton-lang/triton/pull/4414), see e.g. [here](https://github.com/triton-lang/triton/blob/v3.3.1/python/setup.py#L144-L157)).
> 
> I haven't tested exactly my PR as it is in nixpkgs, but I've tested a variant of it in the context of [maipkgs](https://github.com/stephen-huan/maipkgs/blob/0d533b97e169f928be3323d83f7237eea7a96847/pkgs/triton-cpu/default.nix#L8-L33) as I need some workarounds to avoid (1) the tests hanging and (2) running out of memory with multiple cores. It's possible I missed something though, so tests appreciated.

Thanks a lot for taking up this one!
Let's keep working on your PR. I'll try to do more testing ASAP.

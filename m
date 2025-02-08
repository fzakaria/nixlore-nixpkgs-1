From: "peterwaller-arm" <peterwaller-arm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.compiler-rt: drop libc-free patch
Date: Sat, 08 Feb 2025 11:00:58 +0000
Message-ID: <380213.c2644940214@nixpkgs.nixlore.dev>
In-Reply-To: <380213@nixpkgs.nixlore.dev>
References: <380213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380213#issuecomment-2644940214
X-GitHub-Login: peterwaller-arm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since [llvm/llvm-project#125922](https://github.com/llvm/llvm-project/pull/125922) was closed, let's drop the patch. Also unbreaks `llvmPackages_git.compiler-rt` from eval.

If you're referring to the eval breakage; I think it's because the patch applies to both _20 and _git, but the patch only exists in the _20 directory, so _git is broken.

The patch remains necessary for nixpkgs to build `useLLVM` packages on aarch64, for now. I closed https://github.com/llvm/llvm-project/pull/125922 because it may not be the right approach for LLVM, or it needs more momentum behind it. The question we'd need to answer is if the nixpkgs side really needs a libc-free compiler-rt or if we can instead provide the libc headers to the compiler-rt builtins build.

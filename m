From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] llvmPackages_20.libc-full: fix building
Date: Fri, 21 Mar 2025 05:02:56 +0000
Message-ID: <385706.c2742303324@nixpkgs.nixlore.dev>
In-Reply-To: <385706@nixpkgs.nixlore.dev>
References: <385706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385706#issuecomment-2742303324
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've gone ahead and mark `pkgsLLVMLibc` as static since it doesn't have a dynamic linker, this required symlinking `Scrt1.o` as `crt1.o` since the LLVM libc CMake doesn't do that. I've also added scudo as detailed in https://libc.llvm.org/full_host_build.html so we can get malloc.

`pkgsLLVM.pkgsLLVMLibc.stdenv` *almost* builds now. It requires overriding `llvmPackages` to `llvmPackages_git` and changing `libcCrossChooser` to pull the libc from there as well.

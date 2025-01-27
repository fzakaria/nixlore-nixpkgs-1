From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.tree-sitter on aarch64-linux
Date: Mon, 27 Jan 2025 11:53:44 +0000
Message-ID: <372375.c2615555813@nixpkgs.nixlore.dev>
In-Reply-To: <372375@nixpkgs.nixlore.dev>
References: <372375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372375#issuecomment-2615555813
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisected this issue to a few commits, caused by [gcc](https://gcc.gnu.org/gcc-14/porting_to.html), [llvm](https://releases.llvm.org/19.1.0/tools/clang/docs/ReleaseNotes.html) (or gettext but unlikely).

Bad commit: aa5514970677
Good commit: 0d933223a8b6
Moreover cherry-picking the following commits on top of the good commit, will result in this failure:
- 2113dc202018 gcc: gcc13 -> gcc14
- 22f218c9b0aa gettext: 0.21.1 -> 0.22.4
- 28f966f9e0a4 stdenv: rebuild gettext with working iconv
- 8c25817ccd14 llvmPackages: llvmPackages_{16,18} -> llvmPackages_19
- 227075c83ec9 gettext: implement clang 18 on Darwin workaround
- b4ccd4a123ac llvmPackages_{13,14,15,16,17}.compiler-rt: reorder cfi_startproc after label
- 2de1b4b14e17 gcc{10,11,12,13,14}: reorder .cfi_startproc with label

I'm not sure how to continue debugging/fixing this issue

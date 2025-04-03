From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: llvmPackages.compiler-rt-nolibc
Date: Thu, 03 Apr 2025 07:44:32 +0000
Message-ID: <380604.c2774766891@nixpkgs.nixlore.dev>
In-Reply-To: <380604@nixpkgs.nixlore.dev>
References: <380604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380604#issuecomment-2774766891
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am getting the same error while trying to build [#prootTermux-aarch64](https://github.com/nix-community/nix-on-droid/blob/5d88ff2519e4952f8d22472b52c531bb5f1635fc/scripts/deploy.sh#L62) with a newer `nixpkgs` than the one that is used currently. While it is not using the exact same compiler-rt variant that this issue is about (`compiler-rt-static-aarch64-unknown-linux-android-18.1.8`), I think they are related.

It seems like it is caused by 7043e14baac7db2a9cfaf23043ef94501269f42a (#297144).

I am new to NixOS and I am not that familiar with LLVM, so I have not had much luck finding out why this issue occurs, but as a workaround you can revert the commit.

Edit: The tree has changed a fair bit so it is difficult to revert as an easy fix, but the commit before it was merged works.

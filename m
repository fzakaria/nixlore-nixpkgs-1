From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.libcxx: Fix FreeBSD build
Date: Sat, 20 Apr 2024 08:17:42 +0000
Message-ID: <305408.c2067600529@nixpkgs.nixlore.dev>
In-Reply-To: <305408@nixpkgs.nixlore.dev>
References: <305408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305408#issuecomment-2067600529
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [ce789e7](https://github.com/NixOS/nixpkgs/commit/ce789e7e35e7cf72f5424f35d1b8b3ffcedd9226) wasn't quite right, because multiple outputs.

https://github.com/NixOS/nixpkgs/commit/ce789e7e35e7cf72f5424f35d1b8b3ffcedd9226 got it right except for llvm12, all the others (13-git) were handled properly. not sure how llvm12 was missed as i diffed the files against themselves but i might've been sloppy there if the freebsd build was broken in other ways, though i thought 12 worked and 13 & 14 were broken due to libunwind or something, but that could've been pkgsLLVM or aarch64 pkgsLLVM. 

https://github.com/NixOS/nixpkgs/blob/ce789e7e35e7cf72f5424f35d1b8b3ffcedd9226/pkgs/development/compilers/llvm/16/libcxx/default.nix#L101-L107

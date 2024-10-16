From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llvmPackages_12: build from monorepo source
Date: Wed, 16 Oct 2024 10:54:45 +0000
Message-ID: <348568.c2416459810@nixpkgs.nixlore.dev>
In-Reply-To: <348568@nixpkgs.nixlore.dev>
References: <348568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348568#issuecomment-2416459810
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libcxx` wasn't built with libc++ available from what I can tell:

https://github.com/NixOS/nixpkgs/blob/665ebfb253caba7b85c2affefe2a92b305def4e6/pkgs/development/compilers/llvm/12/default.nix#L421

The difference seems to be that we use the bootstrap stdenv now:

https://github.com/NixOS/nixpkgs/blob/0d7fbcdaa1d959bac0ade9eff3c256a5caac050a/pkgs/development/compilers/llvm/common/default.nix#L1129-L1133

But for libunwind I can't find such a difference.

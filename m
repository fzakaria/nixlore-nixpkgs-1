From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] limine: reformat, update, build single arch
Date: Tue, 17 Sep 2024 21:21:32 +0000
Message-ID: <341087.c2356958214@nixpkgs.nixlore.dev>
In-Reply-To: <341087@nixpkgs.nixlore.dev>
References: <341087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341087#issuecomment-2356958214
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy which LLVM version is used on Darwin in `llvmPackages`? https://github.com/NixOS/nixpkgs/blob/261a20d9080cfc1bd7730c6ab1e1d6491d68cf15/pkgs/top-level/all-packages.nix#L15439-L15456 
suggests that darwin uses 16 while `elf64loongarch` was added here https://github.com/llvm/llvm-project/commit/6084ee742064cf8121444febee342133b0cb7abd and this commit is available since llvm 17.

I guess it should be enough to switch to `llvmPackages_latest.stdenv`

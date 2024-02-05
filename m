From: "bergey" <bergey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: llvm-16.0.6
Date: Mon, 05 Feb 2024 09:49:34 +0000
Message-ID: <284056.c1926590778@nixpkgs.nixlore.dev>
In-Reply-To: <284056@nixpkgs.nixlore.dev>
References: <284056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284056#issuecomment-1926590778
X-GitHub-Login: bergey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have been encountering this failure on my Mac and finally got around to investigating.  This was [reported upstream](https://github.com/llvm/llvm-project/issues/64908) with [a patch to disable on Darwin](https://reviews.llvm.org/D158560#) but the patch was not accepted.  I skipped the test by adding `rm test/tools/llvm-objcopy/ELF/strip-preserve-atime.test` to [this postPatch phase where we remove other tests](https://github.com/nixos/nixpkgs/blob/master/pkgs/development/compilers/llvm/16/llvm/default.nix#L223).  This unblocks my work, although I suppose it would be better for Nixpkgs to only disable on Darwin, or for someone upstream to trace what is touching the file mid-test.

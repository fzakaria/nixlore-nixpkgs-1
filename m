From: "sukhmel" <sukhmel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: llvmPackages.libunwind
Date: Sat, 19 Jul 2025 17:37:29 +0000
Message-ID: <379993.c3092474003@nixpkgs.nixlore.dev>
In-Reply-To: <379993@nixpkgs.nixlore.dev>
References: <379993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379993#issuecomment-3092474003
X-GitHub-Login: sukhmel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@greg-hellings thank you, albeit I think this is a different issue or a different architecture. I was directed to a PR that looks related to my issue: https://github.com/NixOS/nixpkgs/pull/417354

Also, I was able to pinpoint a problematic derivation to be `nixpkgs#pkgsCross.musl64.pkgsStatic.pkgsLLVM.libunwind` (there is a comment about this being not what I look for, but I don't quite understand it). I am not entirely sure this derivation is the same as the one I tried to build with `nix-shell -p …` but the hash of the derivation that fails to build is the same, although it seems to not be the derivation itself, only a dependency.

Sorry, I'm not being very clear, as this is quite confusing for me.

Upd: it occurred to me that I can just try building `master` branch of `nixpkgs` to see if the problem is gone, ~~now I am waiting for the build to finish~~ and the build is still broken like this for me:
```shell
▷ git log | head -n 3
commit 9306cff28b039face2f5ceb60f4fe61ec18ac276
Author: nixpkgs-merge-bot[bot] <148217876+nixpkgs-merge-bot[bot]@users.noreply.github.com>
Date:   Sat Jul 19 17:38:08 2025 +0000
▷ nix build ".#pkgsCross.musl64.pkgsStatic.pkgsLLVM.libunwind" |& grep -i error:
error: builder for '/nix/store/d7rgbq4jp8kk2cr4r6f05933k31cxwc0-libunwind-static-x86_64-unknown-linux-musl-19.1.7.drv' failed with exit code 1;
       > ERROR: noBrokenSymlinks: the symlink /nix/store/gyyrrk7qikrbwdxydsl70p1q1bzx1ynx-libunwind-static-x86_64-unknown-linux-musl-19.1.7/lib/libgcc_s.so.1 points to a missing target: /nix/store/gyyrrk7qikrbwdxydsl70p1q1bzx1ynx-libunwind-static-x86_64-unknown-linux-musl-19.1.7/lib/libunwind.so
       > ERROR: noBrokenSymlinks: the symlink /nix/store/gyyrrk7qikrbwdxydsl70p1q1bzx1ynx-libunwind-static-x86_64-unknown-linux-musl-19.1.7/lib/libgcc_s.so points to a missing target: /nix/store/gyyrrk7qikrbwdxydsl70p1q1bzx1ynx-libunwind-static-x86_64-unknown-linux-musl-19.1.7/lib/libunwind.so
       > ERROR: noBrokenSymlinks: found 2 dangling symlinks, 0 reflexive symlinks and 0 unreadable symlinks
error: 1 dependencies of derivation '/nix/store/psj89bnzx0c164l084yzn2rpw92jq0vi-x86_64-unknown-linux-musl-clang-wrapper-19.1.7.drv' failed to build
error: 1 dependencies of derivation '/nix/store/09456p44ca8m8f1dbcc40cwgvj8lkdnn-stdenv-darwin.drv' failed to build
error: 1 dependencies of derivation '/nix/store/clxnypfckzn9137nbikzk8szjd17ws64-libunwind-static-x86_64-unknown-linux-musl-1.8.2.drv' failed to build
```

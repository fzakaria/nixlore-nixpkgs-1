From: "sukhmel" <sukhmel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: llvmPackages.libunwind
Date: Thu, 17 Jul 2025 12:17:45 +0000
Message-ID: <379993.c3083850392@nixpkgs.nixlore.dev>
In-Reply-To: <379993@nixpkgs.nixlore.dev>
References: <379993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379993#issuecomment-3083850392
X-GitHub-Login: sukhmel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this seems to reproduce again with such a command

`nix-shell -p libunwind --arg crossSystem "{ config = \"x86_64-unknown-linux-musl\"; useLLVM = true; isStatic = true; }"`

But I am not well versed to tell what channel does it build against

```
       > [0/1] Install the project...
       > -- Install configuration: "Release"
       > -- Installing: /nix/store/xgfcb37mdzp6ilcw6sc2h9av5zzxpy2r-libunwind-static-x86_64-unknown-linux-musl-19.1.7-dev/include/__libunwind_config.h
       > -- Installing: /nix/store/xgfcb37mdzp6ilcw6sc2h9av5zzxpy2r-libunwind-static-x86_64-unknown-linux-musl-19.1.7-dev/include/libunwind.h
       > -- Installing: /nix/store/xgfcb37mdzp6ilcw6sc2h9av5zzxpy2r-libunwind-static-x86_64-unknown-linux-musl-19.1.7-dev/include/libunwind.modulemap
       > -- Installing: /nix/store/xgfcb37mdzp6ilcw6sc2h9av5zzxpy2r-libunwind-static-x86_64-unknown-linux-musl-19.1.7-dev/include/mach-o/compact_unwind_encoding.h
       > -- Installing: /nix/store/xgfcb37mdzp6ilcw6sc2h9av5zzxpy2r-libunwind-static-x86_64-unknown-linux-musl-19.1.7-dev/include/unwind_arm_ehabi.h
       > -- Installing: /nix/store/xgfcb37mdzp6ilcw6sc2h9av5zzxpy2r-libunwind-static-x86_64-unknown-linux-musl-19.1.7-dev/include/unwind_itanium.h
       > -- Installing: /nix/store/xgfcb37mdzp6ilcw6sc2h9av5zzxpy2r-libunwind-static-x86_64-unknown-linux-musl-19.1.7-dev/include/unwind.h
       > -- Installing: /nix/store/c0lclm5kvzamwmqsb9dsac02943x4zbm-libunwind-static-x86_64-unknown-linux-musl-19.1.7/lib/libunwind.a
       > Running phase: fixupPhase
       > shrinking RPATHs of ELF executables and libraries in /nix/store/c0lclm5kvzamwmqsb9dsac02943x4zbm-libunwind-static-x86_64-unknown-linux-musl-19.1.7
       > checking for references to /private/tmp/nix-build-libunwind-static-x86_64-unknown-linux-musl-19.1.7.drv-0/ in /nix/store/c0lclm5kvzamwmqsb9dsac02943x4zbm-libunwind-static-x86_64-unknown-linux-musl-19.1.7...
       > patching script interpreter paths in /nix/store/c0lclm5kvzamwmqsb9dsac02943x4zbm-libunwind-static-x86_64-unknown-linux-musl-19.1.7
       > stripping (with command x86_64-unknown-linux-musl-strip and flags -S) in  /nix/store/c0lclm5kvzamwmqsb9dsac02943x4zbm-libunwind-static-x86_64-unknown-linux-musl-19.1.7/lib
       > shrinking RPATHs of ELF executables and libraries in /nix/store/xgfcb37mdzp6ilcw6sc2h9av5zzxpy2r-libunwind-static-x86_64-unknown-linux-musl-19.1.7-dev
       > checking for references to /private/tmp/nix-build-libunwind-static-x86_64-unknown-linux-musl-19.1.7.drv-0/ in /nix/store/xgfcb37mdzp6ilcw6sc2h9av5zzxpy2r-libunwind-static-x86_64-unknown-linux-musl-19.1.7-dev...
       > patching script interpreter paths in /nix/store/xgfcb37mdzp6ilcw6sc2h9av5zzxpy2r-libunwind-static-x86_64-unknown-linux-musl-19.1.7-dev
       > ERROR: noBrokenSymlinks: the symlink /nix/store/c0lclm5kvzamwmqsb9dsac02943x4zbm-libunwind-static-x86_64-unknown-linux-musl-19.1.7/lib/libgcc_s.so.1 points to a missing target: /nix/store/c0lclm5kvzamwmqsb9dsac02943x4zbm-libunwind-static-x86_64-unknown-linux-musl-19.1.7/lib/libunwind.so
       > ERROR: noBrokenSymlinks: the symlink /nix/store/c0lclm5kvzamwmqsb9dsac02943x4zbm-libunwind-static-x86_64-unknown-linux-musl-19.1.7/lib/libgcc_s.so points to a missing target: /nix/store/c0lclm5kvzamwmqsb9dsac02943x4zbm-libunwind-static-x86_64-unknown-linux-musl-19.1.7/lib/libunwind.so
       > ERROR: noBrokenSymlinks: found 2 dangling symlinks, 0 reflexive symlinks and 0 unreadable symlinks
```

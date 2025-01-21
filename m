From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixel: 4.1.0 -> 5.1.1 + Add Update Script
Date: Tue, 21 Jan 2025 16:25:04 +0000
Message-ID: <369124.c2605193327@nixpkgs.nixlore.dev>
In-Reply-To: <369124@nixpkgs.nixlore.dev>
References: <369124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369124#issuecomment-2605193327
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**NOTE** the following failure does not occur for the `master` branch build of `nixel`.

Result of `nixpkgs-review pr 369124` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- nixel
```
  running: env -u IPHONEOS_DEPLOYMENT_TARGET "/nix/store/05lm9x40bab10mw9fpabkrqz9zmkwlbp-clang-wrapper-19.1.6/bin/cc" "-O3" "-ffunction-sections" "-fdata-sections" "-fPIC" "-m64" "-arch" "x86_64" "-I" "src" "-o" "/private/tmp/nix-build-nixel-5.1.1.drv-0/source/target/x86_64-apple-darwin/release/build/nixel-aa01d70438716331/out/src/utils.o" "-c" "src/utils.cc"
  cargo:warning=src/utils.cc:5:10: fatal error: 'cstring' file not found
  cargo:warning=    5 | #include <cstring>
  cargo:warning=      |          ^~~~~~~~~
  cargo:warning=1 error generated.
  exit status: 1

  --- stderr
  Failed to run rustfmt: No such file or directory (os error 2) (non-fatal, continuing)


  error occurred: Command env -u IPHONEOS_DEPLOYMENT_TARGET "/nix/store/05lm9x40bab10mw9fpabkrqz9zmkwlbp-clang-wrapper-19.1.6/bin/cc" "-O3" "-ffunction-sections" "-fdata-sections" "-fPIC" "-m64" "-arch" "x86_64" "-I" "src" "-o" "/private/tmp/nix-build-nixel-5.1.1.drv-0/source/target/x86_64-apple-darwin/release/build/nixel-aa01d70438716331/out/src/utils.o" "-c" "src/utils.cc" with args "cc" did not execute successfully (status code exit status: 1).
```

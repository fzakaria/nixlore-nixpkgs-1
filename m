From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbsd: move packages into their own modules
Date: Sun, 28 Apr 2024 18:06:48 +0000
Message-ID: <305864.c2081580848@nixpkgs.nixlore.dev>
In-Reply-To: <305864@nixpkgs.nixlore.dev>
References: <305864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305864#issuecomment-2081580848
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has broken `pkgsCross.x86_64-freebsd.evdev-proto`:
```
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:9:12:
            8|
            9|   strict = derivationStrict drvAttrs;
             |            ^
           10|

       … while evaluating derivation 'evdev-proto-x86_64-unknown-freebsd13-6.7'
         whose name attribute is located at /home/qyliss/src/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:331:7

       … while evaluating attribute 'ABI_FILE' of derivation 'evdev-proto-x86_64-unknown-freebsd13-6.7'
         at /home/qyliss/src/nixpkgs/pkgs/os-specific/bsd/freebsd/evdev-proto/default.nix:31:3:
           30|
           31|   ABI_FILE = runCommandCC "abifile" {} "$CC -shared -o $out";
             |   ^
           32|   CLEAN_FETCH_ENV = true;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: infinite recursion encountered
       at /home/qyliss/src/nixpkgs/pkgs/os-specific/bsd/netbsd/pkgs/mkDerivation.nix:63:25:
           62|   MKRELRO = "no";
           63| } // lib.optionalAttrs (stdenv'.cc.isClang or false) {
             |                         ^
           64|   HAVE_LLVM = lib.versions.major (lib.getVersion stdenv'.cc.cc);
```

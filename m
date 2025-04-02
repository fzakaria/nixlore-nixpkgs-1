From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jemalloc: fix reproducibility issues
Date: Wed, 02 Apr 2025 09:00:25 +0000
Message-ID: <393724.c2771897093@nixpkgs.nixlore.dev>
In-Reply-To: <393724@nixpkgs.nixlore.dev>
References: <393724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393724#issuecomment-2771897093
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build on MacOS just finished, it is indeed not reproducible yet.
```
❯ nix build .#jemalloc --rebuild --keep-failed
note: keeping build directory '/private/tmp/nix-build-jemalloc-5.3.0.drv-2'
error: derivation 'p4cfjkf4l1p03k92kmsh6hb1xgys26gd-jemalloc-5.3.0.drv' may not be deterministic: outputs differ
         output differs: output '/nix/store/wlk1gb79h397r70r8gcpwcxcpkzm4d39-jemalloc-5.3.0' differs from '/nix/store/wlk1gb79h397r70r8gcpwcxcpkzm4d39-jemalloc-5.3.0.check'
❯ diffoscope /nix/store/wlk1gb79h397r70r8gcpwcxcpkzm4d39-jemalloc-5.3.0 /nix/store/wlk1gb79h397r70r8gcpwcxcpkzm4d39-jemalloc-5.3.0.check --exclude-directory-metadata recursive
--- /nix/store/wlk1gb79h397r70r8gcpwcxcpkzm4d39-jemalloc-5.3.0
+++ /nix/store/wlk1gb79h397r70r8gcpwcxcpkzm4d39-jemalloc-5.3.0.check
│   --- /nix/store/wlk1gb79h397r70r8gcpwcxcpkzm4d39-jemalloc-5.3.0/lib
├── +++ /nix/store/wlk1gb79h397r70r8gcpwcxcpkzm4d39-jemalloc-5.3.0.check/lib
│ │   --- /nix/store/wlk1gb79h397r70r8gcpwcxcpkzm4d39-jemalloc-5.3.0/lib/libjemalloc.2.dylib
│ ├── +++ /nix/store/wlk1gb79h397r70r8gcpwcxcpkzm4d39-jemalloc-5.3.0.check/lib/libjemalloc.2.dylib
│ │ ├── x86_64
│ │ │┄ Format-specific differences are supported for this file format but no file-specific differences were detected; falling back to a binary diff. file(1) reports: Mach-O 64-bit x86_64 dynamically linked shared library, flags:<NOUNDEFS|DYLDLINK|TWOLEVEL|WEAK_DEFINES|BINDS_TO_WEAK|NO_REEXPORTED_DYLIBS>
│ │ │ @@ -101,15 +101,15 @@
│ │ │  00000640: 0200 0000 1800 0000 3043 0700 1e06 0000  ........0C......
│ │ │  00000650: d4a6 0700 7098 0000 0b00 0000 5000 0000  ....p.......P...
│ │ │  00000660: 0000 0000 e502 0000 e502 0000 0103 0000  ................
│ │ │  00000670: e605 0000 3800 0000 0000 0000 0000 0000  ....8...........
│ │ │  00000680: 0000 0000 0000 0000 0000 0000 0000 0000  ................
│ │ │  00000690: 10a5 0700 7100 0000 0000 0000 0000 0000  ....q...........
│ │ │  000006a0: 0000 0000 0000 0000 1b00 0000 1800 0000  ................
│ │ │ +000006b0: 3dfa 126c cc0e 30fd b910 ec96 6d13 376d  =..l..0.....m.7m
│ │ │ -000006b0: f70e 17bf c2bd 3587 b446 9663 7960 28e0  ......5..F.cy`(.
│ │ │  000006c0: 3200 0000 2000 0000 0100 0000 0003 0b00  2... ...........
│ │ │  000006d0: 0003 0b00 0100 0000 0300 0000 0010 ba03  ................
│ │ │  000006e0: 2a00 0000 1000 0000 0000 0000 0000 0000  *...............
│ │ │  000006f0: 0c00 0000 6800 0000 1800 0000 0200 0000  ....h...........
│ │ │  00000700: 0000 0100 0000 0100 2f6e 6978 2f73 746f  ......../nix/sto
│ │ │  00000710: 7265 2f61 7978 7670 7838 6268 3334 3263  re/ayxvpx8bh342c
│ │ │  00000720: 7639 6c30 3433 3331 3577 6870 7972 3561  v9l043315whpyr5a
```
Perhaps the issue is the same as for Judy in https://github.com/NixOS/nixpkgs/pull/394620?

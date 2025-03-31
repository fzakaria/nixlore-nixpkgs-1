From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] judy: make build reproducible by removing timestamps from manpages and LC_UUID on macos
Date: Mon, 31 Mar 2025 18:56:20 +0000
Message-ID: <394620.c2767127502@nixpkgs.nixlore.dev>
In-Reply-To: <394620@nixpkgs.nixlore.dev>
References: <394620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394620#issuecomment-2767127502
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A diffoscope session later:
```
❯ cd NixOS/nixpkgs
❯ nix shell nixpkgs#gh nixpkgs#diffoscopeMinimal nixpkgs#darwin.binutils nixpkgs#gitMinimal
❯ gh pr checkout 394620
❯ nix build .#judy -L
❯ nix build .#judy -L --rebuild
❯ diffoscope /nix/store/pg3rddz73hnhrbylwppzfizhx4malnbx-judy-1.0.5 /nix/store/pg3rddz73hnhrbylwppzfizhx4malnbx-judy-1.0.5.check --exclude-directory-metadata recursive
--- /nix/store/pg3rddz73hnhrbylwppzfizhx4malnbx-judy-1.0.5
+++ /nix/store/pg3rddz73hnhrbylwppzfizhx4malnbx-judy-1.0.5.check
│   --- /nix/store/pg3rddz73hnhrbylwppzfizhx4malnbx-judy-1.0.5/lib
├── +++ /nix/store/pg3rddz73hnhrbylwppzfizhx4malnbx-judy-1.0.5.check/lib
│ │   --- /nix/store/pg3rddz73hnhrbylwppzfizhx4malnbx-judy-1.0.5/lib/libJudy.1.dylib
│ ├── +++ /nix/store/pg3rddz73hnhrbylwppzfizhx4malnbx-judy-1.0.5.check/lib/libJudy.1.dylib
│ │ ├── x86_64
│ │ │┄ Format-specific differences are supported for this file format but no file-specific differences were detected; falling back to a binary diff. file(1) reports: Mach-O 64-bit x86_64 dynamically linked shared library, flags:<NOUNDEFS|DYLDLINK|TWOLEVEL|NO_REEXPORTED_DYLIBS>
│ │ │ @@ -75,16 +75,16 @@
│ │ │  000004a0: b0f0 0400 280b 0000 0200 0000 1800 0000  ....(...........
│ │ │  000004b0: a0fe 0400 4201 0000 0813 0500 b00e 0000  ....B...........
│ │ │  000004c0: 0b00 0000 5000 0000 0000 0000 8200 0000  ....P...........
│ │ │  000004d0: 8200 0000 b600 0000 3801 0000 0a00 0000  ........8.......
│ │ │  000004e0: 0000 0000 0000 0000 0000 0000 0000 0000  ................
│ │ │  000004f0: 0000 0000 0000 0000 c012 0500 1200 0000  ................
│ │ │  00000500: 0000 0000 0000 0000 0000 0000 0000 0000  ................
│ │ │ +00000510: 1b00 0000 1800 0000 f1d9 1d04 21ba 326a  ............!.2j
│ │ │ +00000520: 80cc 5253 a879 0eb3 3200 0000 2000 0000  ..RS.y..2... ...
│ │ │ -00000510: 1b00 0000 1800 0000 3171 dbe6 8ddf 3bb1  ........1q....;.
│ │ │ -00000520: a101 95c5 a906 202b 3200 0000 2000 0000  ...... +2... ...
│ │ │  00000530: 0100 0000 0003 0b00 0003 0b00 0100 0000  ................
│ │ │  00000540: 0300 0000 0010 ba03 2a00 0000 1000 0000  ........*.......
│ │ │  00000550: 0000 0000 0000 0000 0c00 0000 6800 0000  ............h...
│ │ │  00000560: 1800 0000 0200 0000 0000 0d00 0000 0d00  ................
│ │ │  00000570: 2f6e 6978 2f73 746f 7265 2f63 6263 6a76  /nix/store/cbcjv
│ │ │  00000580: 636c 3932 356e 6e78 6266 7a6e 6230 6e72  cl925nnxbfznb0nr
│ │ │  00000590: 6937 7733 6878 3934 7772 332d 6765 7474  i7w3hx94wr3-gett
```

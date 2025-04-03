From: "3pleX-dev" <3pleX-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: nyan
Date: Thu, 03 Apr 2025 16:48:43 +0000
Message-ID: <389710.c2776397315@nixpkgs.nixlore.dev>
In-Reply-To: <389710@nixpkgs.nixlore.dev>
References: <389710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389710#issuecomment-2776397315
X-GitHub-Login: 3pleX-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @raboof, I was able to trace this down to LC_UUID differences on macos, and after setting `-no_uuid` in the `preConfigure` phase, the uuid's were gone. But then when I test for reproducibility again I still get differences in the same files (`bin/nyancat` and `lib/libnyan.0.3.0.dylib`):
```sh
nix run nixpkgs#diffoscopeMinimal -- --exclude-directory-metadata recursive /nix/store/19dm3v5g3142xyids424p9xnzc0231ij-nyan-0.3.1 /nix/store/19dm3v5g3142xyids424p9xnzc0231ij-nyan-0.3.1.check
--- /nix/store/19dm3v5g3142xyids424p9xnzc0231ij-nyan-0.3.1
+++ /nix/store/19dm3v5g3142xyids424p9xnzc0231ij-nyan-0.3.1.check
│   --- /nix/store/19dm3v5g3142xyids424p9xnzc0231ij-nyan-0.3.1/bin
├── +++ /nix/store/19dm3v5g3142xyids424p9xnzc0231ij-nyan-0.3.1.check/bin
│ │   --- /nix/store/19dm3v5g3142xyids424p9xnzc0231ij-nyan-0.3.1/bin/nyancat
│ ├── +++ /nix/store/19dm3v5g3142xyids424p9xnzc0231ij-nyan-0.3.1.check/bin/nyancat
│ │ ├── arm64
│ │ │┄ Format-specific differences are supported for this file format but no file-specific differences were detected; falling back to a binary diff. file(1) reports: Mach-O 64-bit arm64 executable, flags:<NOUNDEFS|DYLDLINK|TWOLEVEL|WEAK_DEFINES|BINDS_TO_WEAK|PIE>
│ │ │ @@ -7569,16 +7569,16 @@
│ │ │  0001d900: 0000 0018 0000 0000 fade 0c02 0000 0428  ...............(
│ │ │  0001d910: 0002 0400 0002 0002 0000 0068 0000 0058  ...........h...X
│ │ │  0001d920: 0000 0000 0000 001e 0001 d8f0 2002 000c  ............ ...
│ │ │  0001d930: 0000 0000 0000 0000 0000 0000 0000 0000  ................
│ │ │  0001d940: 0000 0000 0000 0000 0000 0000 0000 0000  ................
│ │ │  0001d950: 0000 0000 0000 c000 0000 0000 0000 0001  ................
│ │ │  0001d960: 6e79 616e 6361 7400 0000 0000 0000 0000  nyancat.........
│ │ │ +0001d970: 11ab 14d7 e3d8 eb1a 9089 3522 d111 c53f  ..........5"...?
│ │ │ +0001d980: f0d5 a4b1 a034 341b 872d 13a8 cecb b2d3  .....44..-......
│ │ │ -0001d970: c76b a219 79ec 9e87 1ebf 59df 32df 7629  .k..y.....Y.2.v)
│ │ │ -0001d980: bacd 099c 325c da64 7490 394d 4060 8c92  ....2\.dt.9M@`..
│ │ │  0001d990: ad7f acb2 586f c6e9 66c0 04d7 d1d1 6b02  ....Xo..f.....k.
│ │ │  0001d9a0: 4f58 05ff 7cb4 7c7a 85da bd8b 4889 2ca7  OX..|.|z....H.,.
│ │ │  0001d9b0: 901e 5f9e 3f95 1256 8a4b 56ad 32ab fb6d  .._.?..V.KV.2..m
│ │ │  0001d9c0: 7d9d 4b44 6347 deea a9d3 d98f a590 f190  }.KDcG..........
│ │ │  0001d9d0: 1acb e665 eec3 903c 45be ebd7 fb1f e1c6  ...e...<E.......
│ │ │  0001d9e0: 2faa ba4e 0e37 f4d6 aca1 a3dc e0ba 3f91  /..N.7........?.
│ │ │  0001d9f0: d45f afd5 5bc6 13b1 7e5f 76cb 3c58 0110  ._..[...~_v.<X..
│   --- /nix/store/19dm3v5g3142xyids424p9xnzc0231ij-nyan-0.3.1/lib
├── +++ /nix/store/19dm3v5g3142xyids424p9xnzc0231ij-nyan-0.3.1.check/lib
│ │   --- /nix/store/19dm3v5g3142xyids424p9xnzc0231ij-nyan-0.3.1/lib/libnyan.0.3.0.dylib
│ ├── +++ /nix/store/19dm3v5g3142xyids424p9xnzc0231ij-nyan-0.3.1.check/lib/libnyan.0.3.0.dylib
│ │ ├── arm64
│ │ │┄ Format-specific differences are supported for this file format but no file-specific differences were detected; falling back to a binary diff. file(1) reports: Mach-O 64-bit arm64 dynamically linked shared library, flags:<NOUNDEFS|DYLDLINK|TWOLEVEL|WEAK_DEFINES|BINDS_TO_WEAK|NO_REEXPORTED_DYLIBS>
│ │ │ @@ -57058,16 +57058,16 @@
│ │ │  000dee10: 0002 0400 0002 0002 0000 0078 0000 0058  ...........x...X
│ │ │  000dee20: 0000 0000 0000 00df 000d edf0 2002 000c  ............ ...
│ │ │  000dee30: 0000 0000 0000 0000 0000 0000 0000 0000  ................
│ │ │  000dee40: 0000 0000 0000 0000 0000 0000 0000 0000  ................
│ │ │  000dee50: 0000 0000 0007 c000 0000 0000 0000 0000  ................
│ │ │  000dee60: 6c69 626e 7961 6e2e 302e 332e 302e 6479  libnyan.0.3.0.dy
│ │ │  000dee70: 6c69 6200 0000 0000 0000 0000 0000 0000  lib.............
│ │ │ +000dee80: e5ea 054c 881d 6459 f0e5 7109 3fc3 3a60  ...L..dY..q.?.:`
│ │ │ +000dee90: 914f e428 0bed 789a 3053 476e c3dd d538  .O.(..x.0SGn...8
│ │ │ -000dee80: 0e36 5ff5 7618 67d7 0723 1325 a9c1 1c3e  .6_.v.g..#.%...>
│ │ │ -000dee90: f7f4 2aee 502e 2c9d e40c 1f83 25b5 61e5  ..*.P.,.....%.a.
│ │ │  000deea0: 9e2d 7dd0 a67d 6c2c 1182 1357 721e 3180  .-}..}l,...Wr.1.
│ │ │  000deeb0: 1460 a779 046b 5828 4159 9f5e 1f49 8b95  .`.y.kX(AY.^.I..
│ │ │  000deec0: 5fdf 5680 0a00 c33e 00f7 faef ca29 f988  _.V....>.....)..
│ │ │  000deed0: ff3d 7cc4 b328 a615 d5b2 4793 69d8 67bd  .=|..(....G.i.g.
│ │ │  000deee0: ce55 cdf0 66e2 d806 939e e947 8fd0 9668  .U..f......G...h
│ │ │  000deef0: 208e 8e7e 3f56 10b9 04fc 314f cb1d 98c3   ..~?V....1O....
│ │ │  000def00: 09ce f2f0 d0ec 0c46 179a 5e89 69b4 1ffc  .......F..^.i...
```
Then I try to go further by using diff and otool to check for differences in this two files:
`libnyan.0.3.0.dylib`:
```diff
diff -Naur <(otool -l /nix/store/19dm3v5g3142xyids424p9xnzc0231ij-nyan-0.3.1/lib/libnyan.0.3.0.dylib) <(otool -l /nix/store/19dm3v5g3142xyids424p9xnzc0231ij-nyan-0.3.1.check/lib/libnyan.0.3.0.dylib)
--- /dev/fd/11	2025-04-03 17:29:50
+++ /dev/fd/12	2025-04-03 17:29:50
@@ -1,4 +1,4 @@
-/nix/store/19dm3v5g3142xyids424p9xnzc0231ij-nyan-0.3.1/lib/libnyan.0.3.0.dylib:
+/nix/store/19dm3v5g3142xyids424p9xnzc0231ij-nyan-0.3.1.check/lib/libnyan.0.3.0.dylib:
 Load command 0
       cmd LC_SEGMENT_64
   cmdsize 632
```
`nyancat`:
```diff
diff -Naur <(otool -l /nix/store/19dm3v5g3142xyids424p9xnzc0231ij-nyan-0.3.1/bin/nyancat) <(otool -l /nix/store/19dm3v5g3142xyids424p9xnzc0231ij-nyan-0.3.1.check/bin/nyancat)
--- /dev/fd/11	2025-04-03 17:30:26
+++ /dev/fd/12	2025-04-03 17:30:26
@@ -1,4 +1,4 @@
-/nix/store/19dm3v5g3142xyids424p9xnzc0231ij-nyan-0.3.1/bin/nyancat:
+/nix/store/19dm3v5g3142xyids424p9xnzc0231ij-nyan-0.3.1.check/bin/nyancat:
 Load command 0
       cmd LC_SEGMENT_64
   cmdsize 72
```
If you look closely, the only difference here is the first line added by `otool`, which means there’s no actual difference between the two files, right? So I’m not sure why the reproducibility test is still failing. Do you have any idea what might be going on?

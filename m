From: "3pleX-dev" <3pleX-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: python3Packages.pyqt5
Date: Wed, 09 Apr 2025 14:08:14 +0000
Message-ID: <383885.c2789867030@nixpkgs.nixlore.dev>
In-Reply-To: <383885@nixpkgs.nixlore.dev>
References: <383885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383885#issuecomment-2789867030
X-GitHub-Login: 3pleX-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah: I think what's going on is that this package has multiple 'outputs': not just the default 'out' (`/nix/store/vkdd0if2rkbl2vx58phk8g39k7qavgjh-python3.12-pyqt5-5.15.10`), but also a separate `dist` (`/nix/store/hbbimhqxhklgz823mvy31325c3jqhfp8-python3.12-pyqt5-5.15.10-dist`). `--check` checks all outputs and stops at the first mismatch. With your change, it seems the default `out` output is now deterministic, but the `dist` output (which you can build independently with `nix-build . -A pythonPackages.pyqt5.dist`) still has differences (timestamps leaking into the wheel archive).

Ah! Okay Thank you for this insight. The new diffoscope output says it's possibly due to different compression levels
```diff
--- /nix/store/hbbimhqxhklgz823mvy31325c3jqhfp8-python3.12-pyqt5-5.15.10-dist
+++ /nix/store/hbbimhqxhklgz823mvy31325c3jqhfp8-python3.12-pyqt5-5.15.10-dist.check
│   --- /nix/store/hbbimhqxhklgz823mvy31325c3jqhfp8-python3.12-pyqt5-5.15.10-dist/PyQt5-5.15.10-cp39-abi3-manylinux_2_17_x86_64.whl
├── +++ /nix/store/hbbimhqxhklgz823mvy31325c3jqhfp8-python3.12-pyqt5-5.15.10-dist.check/PyQt5-5.15.10-cp39-abi3-manylinux_2_17_x86_64.whl
│┄ Command `'zipdetails --redact --scan --utc {}'` failed with exit code 255. Standard output:
│┄     zipdetails [OPTIONS] file
│┄
│┄     Display details about the internal structure of a Zip file.
│┄
│┄     This is zipdetails version 1.09
│┄
│┄     OPTIONS
│┄          -h     display help
│┄          -v     Verbose - output more stuff
│┄     [...]
│┄ Archive contents identical but files differ, possibly due to different compression levels. Falling back to binary comparison.
│ @@ -1,8 +1,8 @@
│ -00000000: 504b 0304 1400 0000 0800 abab 885a 188e  PK...........Z..
│ +00000000: 504b 0304 1400 0000 0800 76b0 885a 188e  PK........v..Z..
│  00000010: 9881 acca 0000 4026 0300 1600 0000 5079  ......@&......Py
│  00000020: 5174 352f 5174 4f70 656e 474c 2e61 6269  Qt5/QtOpenGL.abi
│  00000030: 332e 736f ecbd 0958 5555 f73f 7e51 512c  3.so...XUU.?~QQ,
│  00000040: 0dde d2a4 512a 2c1a b40b 8262 a581 805e  ....Q*,....b...^
│  00000050: 14f5 2aa8 e410 3382 32dc e0a2 3894 3850  ..*...3.2...8.8P
│  00000060: de88 22cb b299 2ccb 46c9 ca6c 521c 7268  .."...,.F..lR.rh
│  00000070: 24df 7a33 2b25 9b2e 6a65 b34d f2df 6bed  $.z3+%..je.M..k.
│ @@ -3375,15 +3375,15 @@
│  0000d2e0: 751a 4ca0 4055 4da8 e0f8 83dc 58ef 0f71  u.L.@UM.....X..q
│  0000d2f0: 006c 8054 c7be cf9f 0032 b6d2 457b 2c6b  .l.T.....2..E{,k
│  0000d300: d17e 7714 9445 6384 87f5 beb1 03f9 afbb  .~w..Ec.........
│  0000d310: 8fe3 2e2c 55a2 9749 989a 268d a263 1dfb  ...,U..I..&..c..
│  0000d320: 1b3d ff16 67e5 6f59 9514 d9f8 ea52 b9b6  .=..g.oY.....R..
│  0000d330: b460 f37a 8d37 caf5 1a37 77d6 6b7c 135c  .`.z.7...7w.k|.\
│  0000d340: af3b 0997 e481 b0f5 0f50 4b03 0414 0000  .;.......PK.....
│ -0000d350: 0008 0020 ac88 5a12 473c 7ad4 2501 0008  ... ..Z.G<z.%...
│ +0000d350: 0008 00ea b088 5a12 473c 7ad4 2501 0008  ......Z.G<z.%...
│  0000d360: e705 0023 0000 0050 7951 7435 2f5f 514f  ...#...PyQt5/_QO
│  0000d370: 7065 6e47 4c46 756e 6374 696f 6e73 5f32  penGLFunctions_2
│  0000d380: 5f30 2e61 6269 332e 736f ecbd 777c 14c5  _0.abi3.so..w|..
│  0000d390: ff3f 7e24 9488 4822 3522 c229 0163 012e  .?~$..H"5".).c..
│  0000d3a0: 4809 0872 4080 4323 1c3d 229a 0302 0409  H..r@.C#.=".....
│  0000d3b0: 1020 a128 ca21 c520 2211 6916 e094 1654  . .(.!. ".i....T
│  0000d3c0: 242a 4d2c 1cd2 6283 5810 1485 5329 8705  $*M,..b.X...S)..
│ @@ -8080,15 +8080,15 @@
│  0001f8f0: 7909 5b4e fe91 7dfd 350e 595f e27c 7b58  y.[N..}.5.Y_.|{X
│  0001f900: f9e7 e97f c1ec ad4a a414 81ce 704b fa78  .......J....pK.x
│  0001f910: d8f1 fc03 5af1 f4b7 c16e a3f3 5dcb 786e  ....Z....n..].xn
│  0001f920: ff1d d2e7 e789 ecf9 f5df a699 efb6 5633  ..............V3
│  0001f930: 9f67 1cfb 3521 2bae 136c d7b4 fe39 24c9  .g..5!+..l...9$.
│  0001f940: f7e4 cf9a 530f 8c7d 9ffe 5cf3 e9d3 e788  ....S..}..\.....
│  0001f950: 16ec dffd dcb1 ff77 0bfe d3e7 ff01 504b  .......w......PK
│ -0001f960: 0304 1400 0000 0800 0caa 885a ff00 3d1c  ...........Z..=.
│ +0001f960: 0304 1400 0000 0800 55ae 885a ff00 3d1c  ........U..Z..=.
│  0001f970: 1715 1000 e8ce 4100 1400 0000 5079 5174  ......A.....PyQt
│  0001f980: 352f 5174 436f 7265 2e61 6269 332e 736f  5/QtCore.abi3.so
│  0001f990: b45d 077c 9445 b00f d27b 1710 a577 1093  .].|.E...{...w..
│  0001f9a0: 902a 2084 1408 3521 1405 345c 924b 3848  .* ...5!..4\.K8H
│  0001f9b0: ee92 bb4b a8d2 558a d241 8a08 82d2 517a  ...K..U..A....Qz
│  0001f9c0: ef55 3a82 20a0 d241 1191 2e20 22ef 3f77  .U:. ..A... ".?w
│  0001f9d0: 7bc9 25ec 3fa0 efbd fb65 b3bb b3b3 b3fb  {.%.?....e......
│ @@ -73957,15 +73957,15 @@
```
weird thing is when I decompress the whl files and compare with diffoscope there's no actual difference 😩

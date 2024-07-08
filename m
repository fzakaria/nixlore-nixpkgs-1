From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] binwalk, diffoscope: update after Python 3.12
Date: Mon, 08 Jul 2024 20:10:55 +0000
Message-ID: <325623.c2215163630@nixpkgs.nixlore.dev>
In-Reply-To: <325623@nixpkgs.nixlore.dev>
References: <325623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325623#issuecomment-2215163630
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is that behavioural change in binwalk benign? I’m curious as to why a Python upgrade and an import internals change would lead to it finding more binaries.

I was quite surprised to see it as well. You can see from the patch what the detected differences are. 

I checked out upstream (https://salsa.debian.org/reproducible-builds/diffoscope) locally and ran `master`'s copy of binwalk (for me, `/nix/store/ckv7akdj4cjl8qkiij8vraiisw9n6mvj-python3.11-binwalk-2.3.4`):

```
$ /nix/store/ckv7akdj4cjl8qkiij8vraiisw9n6mvj-python3.11-binwalk-2.3.4/bin/binwalk tests/data/test{1,2}.binwalk

Scan Time:     2024-07-08 13:07:08
Target File:   /home/philip/Code/salsa.debian.org/reproducible-builds/diffoscope/tests/data/test1.binwalk
MD5 Checksum:  03bb6be017bd9db1586ee5cc291dd992
Signatures:    411

DECIMAL       HEXADECIMAL     DESCRIPTION
--------------------------------------------------------------------------------
0             0x0             ASCII cpio archive (SVR4 with no CRC), file name: ".", file name length: "0x00000002", file size: "0x00000000"
112           0x70            ASCII cpio archive (SVR4 with no CRC), file name: "dir", file name length: "0x00000004", file size: "0x00000000"
228           0xE4            ASCII cpio archive (SVR4 with no CRC), file name: "dir/link", file name length: "0x00000009", file size: "0x00000006"
356           0x164           ASCII cpio archive (SVR4 with no CRC), file name: "dir/text", file name length: "0x00000009", file size: "0x000001BE"
924           0x39C           ASCII cpio archive (SVR4 with no CRC), file name: "TRAILER!!!", file name length: "0x0000000B", file size: "0x00000000"
1536          0x600           ASCII cpio archive (SVR4 with no CRC), file name: ".", file name length: "0x00000002", file size: "0x00000000"
1648          0x670           ASCII cpio archive (SVR4 with no CRC), file name: "dir", file name length: "0x00000004", file size: "0x00000000"
1764          0x6E4           ASCII cpio archive (SVR4 with no CRC), file name: "dir/link", file name length: "0x00000009", file size: "0x0000000D"
1900          0x76C           ASCII cpio archive (SVR4 with no CRC), file name: "dir/text", file name length: "0x00000009", file size: "0x0000029F"
2692          0xA84           ASCII cpio archive (SVR4 with no CRC), file name: "TRAILER!!!", file name length: "0x0000000B", file size: "0x00000000"


Scan Time:     2024-07-08 13:07:08
Target File:   /home/philip/Code/salsa.debian.org/reproducible-builds/diffoscope/tests/data/test2.binwalk
MD5 Checksum:  d47335a3e695dc2b3dd8bfc56ba476a5
Signatures:    411

DECIMAL       HEXADECIMAL     DESCRIPTION
--------------------------------------------------------------------------------
0             0x0             ASCII cpio archive (SVR4 with no CRC), file name: ".", file name length: "0x00000002", file size: "0x00000000"
112           0x70            ASCII cpio archive (SVR4 with no CRC), file name: "dir", file name length: "0x00000004", file size: "0x00000000"
228           0xE4            ASCII cpio archive (SVR4 with no CRC), file name: "dir/link", file name length: "0x00000009", file size: "0x0000000D"
364           0x16C           ASCII cpio archive (SVR4 with no CRC), file name: "dir/text", file name length: "0x00000009", file size: "0x0000029F"
1156          0x484           ASCII cpio archive (SVR4 with no CRC), file name: "TRAILER!!!", file name length: "0x0000000B", file size: "0x00000000"
1536          0x600           ASCII cpio archive (SVR4 with no CRC), file name: ".", file name length: "0x00000002", file size: "0x00000000"
1648          0x670           ASCII cpio archive (SVR4 with no CRC), file name: "dir", file name length: "0x00000004", file size: "0x00000000"
1764          0x6E4           ASCII cpio archive (SVR4 with no CRC), file name: "dir/link", file name length: "0x00000009", file size: "0x00000006"
1892          0x764           ASCII cpio archive (SVR4 with no CRC), file name: "dir/text", file name length: "0x00000009", file size: "0x000001BE"
2460          0x99C           ASCII cpio archive (SVR4 with no CRC), file name: "TRAILER!!!", file name length: "0x0000000B", file size: "0x00000000"
```

Then, with this PR (note the Python 3.12 in the derivation name):

```
$ /nix/store/2c7kkgy4hbvxjh1rj0cvcvc0r1yb136l-python3.12-binwalk-2.3.4/bin/binwalk tests/data/test{1,2}.binwalk

Scan Time:     2024-07-08 13:08:08
Target File:   /home/philip/Code/salsa.debian.org/reproducible-builds/diffoscope/tests/data/test1.binwalk
MD5 Checksum:  03bb6be017bd9db1586ee5cc291dd992
Signatures:    411

DECIMAL       HEXADECIMAL     DESCRIPTION
--------------------------------------------------------------------------------
0             0x0             ASCII cpio archive (SVR4 with no CRC), file name: ".", file name length: "0x00000002", file size: "0x00000000"
112           0x70            ASCII cpio archive (SVR4 with no CRC), file name: "dir", file name length: "0x00000004", file size: "0x00000000"
228           0xE4            ASCII cpio archive (SVR4 with no CRC), file name: "dir/link", file name length: "0x00000009", file size: "0x00000006"
356           0x164           ASCII cpio archive (SVR4 with no CRC), file name: "dir/text", file name length: "0x00000009", file size: "0x000001BE"
924           0x39C           ASCII cpio archive (SVR4 with no CRC), file name: "TRAILER!!!", file name length: "0x0000000B", file size: "0x00000000"
1536          0x600           ASCII cpio archive (SVR4 with no CRC), file name: ".", file name length: "0x00000002", file size: "0x00000000"
1648          0x670           ASCII cpio archive (SVR4 with no CRC), file name: "dir", file name length: "0x00000004", file size: "0x00000000"
1764          0x6E4           ASCII cpio archive (SVR4 with no CRC), file name: "dir/link", file name length: "0x00000009", file size: "0x0000000D"
1900          0x76C           ASCII cpio archive (SVR4 with no CRC), file name: "dir/text", file name length: "0x00000009", file size: "0x0000029F"
2692          0xA84           ASCII cpio archive (SVR4 with no CRC), file name: "TRAILER!!!", file name length: "0x0000000B", file size: "0x00000000"


Scan Time:     2024-07-08 13:08:08
Target File:   /home/philip/Code/salsa.debian.org/reproducible-builds/diffoscope/tests/data/test2.binwalk
MD5 Checksum:  d47335a3e695dc2b3dd8bfc56ba476a5
Signatures:    411

DECIMAL       HEXADECIMAL     DESCRIPTION
--------------------------------------------------------------------------------
0             0x0             ASCII cpio archive (SVR4 with no CRC), file name: ".", file name length: "0x00000002", file size: "0x00000000"
112           0x70            ASCII cpio archive (SVR4 with no CRC), file name: "dir", file name length: "0x00000004", file size: "0x00000000"
228           0xE4            ASCII cpio archive (SVR4 with no CRC), file name: "dir/link", file name length: "0x00000009", file size: "0x0000000D"
364           0x16C           ASCII cpio archive (SVR4 with no CRC), file name: "dir/text", file name length: "0x00000009", file size: "0x0000029F"
1156          0x484           ASCII cpio archive (SVR4 with no CRC), file name: "TRAILER!!!", file name length: "0x0000000B", file size: "0x00000000"
1536          0x600           ASCII cpio archive (SVR4 with no CRC), file name: ".", file name length: "0x00000002", file size: "0x00000000"
1648          0x670           ASCII cpio archive (SVR4 with no CRC), file name: "dir", file name length: "0x00000004", file size: "0x00000000"
1764          0x6E4           ASCII cpio archive (SVR4 with no CRC), file name: "dir/link", file name length: "0x00000009", file size: "0x00000006"
1892          0x764           ASCII cpio archive (SVR4 with no CRC), file name: "dir/text", file name length: "0x00000009", file size: "0x000001BE"
2460          0x99C           ASCII cpio archive (SVR4 with no CRC), file name: "TRAILER!!!", file name length: "0x0000000B", file size: "0x00000000"
```

What I don't understand is how there were _ever_ two emitted items. Master appears to have 10 as well.

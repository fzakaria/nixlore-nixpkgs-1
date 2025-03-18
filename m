From: "FaustXVI" <FaustXVI@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: Iso images (because of squashfs)
Date: Tue, 18 Mar 2025 11:06:24 +0000
Message-ID: <390696.c2732748382@nixpkgs.nixlore.dev>
In-Reply-To: <390696@nixpkgs.nixlore.dev>
References: <390696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390696#issuecomment-2732748382
X-GitHub-Login: FaustXVI
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @plougher and thanks for your quick answer.

Here are some answers to your questions :

> Is Mksquashfs being used to generate the Squashfs filesystem? If so, then I would not expect Mksquashfs to perform differently on NixOS and a non-NixOS machine given the same input.

Yes, `mksquashfs` is used to generate the filesystem. I tried to make the environment as close as possible using `nix`.
This means that on all OSes, we are using `nix`.
The installed `nix` (whichever version of it) will load a the version of `nix` (so all OSes use the same) at commit `cdd2ef009676ac92b715ff26630164bb88fec4e0` from `nixpkgs`.
That `nix` will load a the version of `squashfs-tools` (4.6.1) of that same commit.
Then `mksquashfs` is used to create a `.squashfs` file containing only the content of the package of `aws-c-common` at commit `3f0a8ac25fb674611b98089ca3a5dd6480175751` of `nixpkgs`.

This is where I can answer these questions :

> Do you mean building a Squashfs file that contains only one package (and nothing else) , and that package is a specific version of nixpkgs#aws-c-common produces a non-reproducible Squashfs file?

Yes, that exactly right, only one package.

> Why would updating nixpkgs alter the situation? Different versions of Mksquashfs, libraries and/or something else?

Updating the `aws-c-common` package doesn't produce the problem, meaning running on NixOS and Xubuntu produce the same result.

> On both NixOS and Xubuntu/Ubuntu or only Xubuntu/Ubuntu?

On NixOS, I always produce something reproducible.
On Xubuntu/Ubuntu, I produce something different and, on some of my collegues computers (not the vms, probably because they reset every time), it may change over time (once or twice a day maybe).

It's work mentioning here that we found a workaround on Xubuntu/Ubuntu to produce the same result as the one on NixOS. To do so, we run the [`nix` command inside a `docker` container with sandboxing enabled](https://hub.docker.com/r/nixos/nix).
This is what made us say "NixOS has the correct value".

Now, for the "hard to answer" questions :

> In other words, what is the difference between the two environments?

That, my friend, is a very good question I wish I had the answer to. I tried as hard as I can to have the same environment on both.

To ease the analysis on your side, [I just committed both `squashfs` files and `.env` files that contains the output of the `env` command](https://github.com/FaustXVI/nix-squashfs-reproducibility/tree/main/results).
You'll see that the only differences are :
- the number of cores available
- the path where the command is run
- the random parts of the `tmp` files and directories

> I would like further clarification as to what is being described here. In particular the number of bytes handled by the squashfs file . Does this refer to the number of bytes input to Mksquashfs, or the number of bytes output by Mksquashfs? Obviously if the input to Mksquashfs differs then it won't generate the same filesystem.

This difference is only present when we compare the `squashfs` file inside an `iso` file.
This can be reproduced on the `iso` branch of the repository.
The `iso` files are too big to be committed.

However, here is the diff of the first bytes.
```
--- /tmp/squashfs-in-iso-generated-on-nixos   2025-03-18 11:12:14.144824616 +0100
+++ /tmp/squashfs-in-iso-generated-on-xubuntu 2025-03-18 11:12:27.342793131 +0100
@@ -1,9 +1,9 @@
 00000000  68 73 71 73 c8 ef 01 00  00 a6 ce 12 00 00 10 00  |hsqs............|
 00000010  b7 02 00 00 06 00 14 00  c0 04 01 00 04 00 00 00  |................|
-00000020  07 15 81 6e 0e 00 00 00  41 b0 0d 15 00 00 00 00  |...n....A.......|
-00000030  39 b0 0d 15 00 00 00 00  ff ff ff ff ff ff ff ff  |9...............|
-00000040  8f f4 eb 14 00 00 00 00  80 68 fa 14 00 00 00 00  |.........h......|
-00000050  8e 80 0b 15 00 00 00 00  53 ac 0d 15 00 00 00 00  |........S.......|
+00000020  07 15 89 6e 0e 00 00 00  0e b0 0d 15 00 00 00 00  |...n............|
+00000030  06 b0 0d 15 00 00 00 00  ff ff ff ff ff ff ff ff  |................|
+00000040  8f f4 eb 14 00 00 00 00  89 68 fa 14 00 00 00 00  |.........h......|
+00000050  4f 80 0b 15 00 00 00 00  20 ac 0d 15 00 00 00 00  |O....... .......|
 00000060  04 80 13 00 00 00 28 b5  2f fd a0 43 69 0f 00 14  |......(./..Ci...|
 00000070  01 02 2a 33 6a 82 4b 10  48 2b b9 01 84 cb e0 fb  |..*3j.K.H+......|
 00000080  cf fe be fa 3f bf fa ba  e3 a8 25 0a 5a 44 9b d3  |....?.....%.ZD..|
```
My understanding is that it was the number of bytes output.

Then the files are mostly the same  until a big section at the end where they don't look alike at all anymore. Here is a "home-made" diff of an extract of the real diff :
```
--- /tmp/squashfs-in-iso-generated-on-nixos   2025-03-18 11:12:14.144824616 +0100
+++ /tmp/squashfs-in-iso-generated-on-xubuntu 2025-03-18 11:12:27.342793131 +0100
-14ec5630  3c 87 d5 02 c0 3d 53 a2  0d e8 07 28 b5 2f fd 60  |<....=S....(./.`|
-14ec5640  00 1f f5 3e 00 3a 61 10  15 48 60 6a 49 1e bc c8  |...>.:a..H`jI...|
-14ec5690  96 02 7f 01 27 01 27 01  59 0f eb 11 ed 10 6e 05  |....'.'.Y.....n.|
-14ec56a0  1e 37 71 7c f1 05 02 0a  74 bc 80 d1 39 72 47 18  |.7q|....t...9rG.|
-14ec56b0  3b 24 6c c3 8e 00 b6 68  b1 9f 37 66 a8 c3 eb 94  |;$l....h..7f....|
-14ec56c0  d0 51 e6 82 30 9f 2f 34  5c 30 c7 4e 22 07 19 4b  |.Q..0./4\0.N"..K|
-14ec56d0  93 44 1a 87 25 22 02 4b  43 44 0b 1c fb bf 41 33  |.D..%".KCD....A3|
-14ec56e0  b3 c1 14 41 42 87 ed f0  91 82 1b 1e 6c 63 8c 0c  |...AB.......lc..|
-14ec56f0  5f b4 0c 60 3b 3c bc c0  c6 e7 1b 92 35 c4 d8 8e  |_..`;<......5...|
+14ec5630  3c 87 d5 02 c0 3d 53 a2  0d ea 07 28 b5 2f fd 60  |<....=S....(./.`|
+14ec5640  00 1f 05 3f 00 0a 61 08  15 48 60 6a 49 1e bc c8  |...?..a..H`jI...|
+14ec5690  96 02 7e 01 27 01 26 01  d6 7a 44 3b 84 5b 81 c7  |..~.'.&..zD;.[..|
+14ec56a0  4d 1c 5f 7c 81 80 02 1d  2f 60 74 8e dc 11 c6 0e  |M._|..../`t.....|
+14ec56b0  09 db b0 23 80 2d 5a ec  e7 8d 19 ea f0 3a 25 74  |...#.-Z......:%t|
+14ec56c0  94 b9 20 cc e7 0b 0d 17  cc b1 93 c8 41 c6 d2 24  |.. .........A..$|
+14ec56d0  91 c6 61 89 88 c0 d2 10  d1 02 c7 fe 6f d0 cc 6c  |..a.........o..l|
+14ec56e0  30 45 90 d0 61 3b 7c a4  e0 86 07 db 18 23 c3 17  |0E..a;|......#..|
+14ec56f0  2d 03 d8 0e 0f 2f b0 f1  f9 86 64 0d 31 b6 a3 43  |-..../....d.1..C|
```
If you compare the `squashfs` files I committed, only the difference at the end is there and it's much smaller. Maybe there is more than one issue in the `iso` case or maybe it's the same issue, many times. I don't know. Fixing the first issue will give us the answer.

> Also what does some data at the end mean? Zeroes at the end of the Squashfs file? Random junk at the end of the Squashfs, or something else?

If you compare the `hexdump` of the two `squashfs` files I committed, you'll see that all diffs look like the first one :
```
--- nixos.squashfs.hexdump  2025-03-18 11:46:01.553369932 +0100
+++ xubuntu.squashfs.hexdump    2025-03-18 11:46:18.280340978 +0100
@@ -69465,235 +69465,235 @@
 00114650  6c 69 62 2f 63 6d 61 6b  65 22 0a 7d 0a 0a 70 6f  |lib/cmake".}..po|
 00114660  73 74 48 6f 6f 6b 73 2b  3d 28 61 64 64 41 77 73  |stHooks+=(addAws|
 00114670  43 43 6f 6d 6d 6f 6e 4d  6f 64 75 6c 65 44 69 72  |CCommonModuleDir|
-00114680  29 0a 7c 8e 02 00 24 01  00 00 00 00 01 00 00 00  |).|...$.........|
+00114680  29 0a 7c 8e 02 00 24 01  00 00 00 00 00 00 00 00  |).|...$.........|
```
Meaning, it's always the `01` (on nixos) that becomes a `00` (on xubuntu)

Let me know if you have any more questions and thanks a lot for your help.

From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crc-reveng: init at 3.0.6
Date: Wed, 25 Feb 2026 19:11:28 +0000
Message-ID: <375220.c3961416281@nixpkgs.nixlore.dev>
In-Reply-To: <375220@nixpkgs.nixlore.dev>
References: <375220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375220#issuecomment-3961416281
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like 3.0.6 had some changes on Feb 11, 2026: <https://sourceforge.net/projects/reveng/files/>

I had a copy of `reveng-3.0.6.tar.xz` sitting in my downloads folder from Sept 23, 2025.
```console
$ sha256sum ~/Downloads/reveng-3.0.6.tar.xz 
aab479af6404daa27bce6725114e28a84b60e4e00c0f6fb021d2b9de8b2b4e4c  /Users/n8henrie/Downloads/reveng-3.0.6.tar.xz
$ sha256sum ~/Downloads/reveng-3.0.6.tar.xz | awk '{ print $1 }' | xargs nix hash convert --hash-algo sha256
sha256-qrR5r2QE2qJ7zmclEU4oqEtg5OAMD2+wIdK53osrTkw=
```
If I compare with a current download:
```console
$ sha256sum ~/Downloads/reveng-3.0.6.tar\(1\).xz 
a552b908d4e7eff713122a4c11deb6eb93f7a5e2defaac1267621fc3778f0365  /Users/n8henrie/Downloads/reveng-3.0.6.tar(1).xz
$ sha256sum ~/Downloads/reveng-3.0.6.tar\(1\).xz | awk '{ print $1 }' | xargs nix hash convert --hash-algo sha256
sha256-pVK5CNTn7/cTEipMEd6265P3peLe+qwSZ2Ifw3ePA2U=
```
And a second time, the hash is at least staying constant (thought perhaps there was some dynamic content like an ad being inserted):
```console
$ sha256sum ~/Downloads/reveng-3.0.6.tar\(2\).xz 
a552b908d4e7eff713122a4c11deb6eb93f7a5e2defaac1267621fc3778f0365  /Users/n8henrie/Downloads/reveng-3.0.6.tar(2).xz
$ sha256sum ~/Downloads/reveng-3.0.6.tar\(2\).xz | awk '{ print $1 }' | xargs nix hash convert --hash-algo sha256
sha256-pVK5CNTn7/cTEipMEd6265P3peLe+qwSZ2Ifw3ePA2U=
```
```console
$ mkdir -p {old,new}
$ tar -C old -xzf /Users/n8henrie/Downloads/reveng-3.0.6.tar.xz 
$ tar -C new -xzf /Users/n8henrie/Downloads/reveng-3.0.6.tar\(1\).xz 
$ diff -r old/ new/
diff -r old/reveng-3.0.6/bin/armtubeos/chafix.inf new/reveng-3.0.6/bin/armtubeos/chafix.inf
1c1
< $.chafix FFFF0B00 FFFF0B00 012E CRC=A02C
---
> $.chafix FFFF0BA1 FFFF0BA1 012E CRC=A02C
diff -r old/reveng-3.0.6/bin/armtubeos/README new/reveng-3.0.6/bin/armtubeos/README
2c2
< Greg Cook, 11 November 2024
---
> Greg Cook, 10 February 2026
9c9
< - EDOS 1.51
---
> - EDOS 1.81
13c13
< - Challenger 2.10
---
> - Challenger 2.20
20c20
< Under DDOS 3.x8 and Challenger 2.10 the CRC RevEng program may be run
---
> Under DDOS 3.x8 and Challenger 2.20 the CRC RevEng program may be run
Binary files old/reveng-3.0.6/bin/armtubeos/SetAddress and new/reveng-3.0.6/bin/armtubeos/SetAddress differ
```

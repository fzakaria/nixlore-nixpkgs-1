From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] llvmPackages: llvmPackages_{16,18} -> llvmPackages_19
Date: Sat, 23 Nov 2024 11:38:13 +0000
Message-ID: <354107.c2495449910@nixpkgs.nixlore.dev>
In-Reply-To: <354107@nixpkgs.nixlore.dev>
References: <354107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354107#issuecomment-2495449910
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says that da65c302a18a59c48111bdf219de09cd4b314ce9 `openjpeg: fix up tests` broke test in `staging` on `x86_64-linux` as:

```
$ nix build --no-link -f. -L pkgsi686Linux.openjpeg
...
openjpeg> 99% tests passed, 3 tests failed out of 1528
openjpeg> Total Test time (real) =  13.90 sec
openjpeg> The following tests FAILED:
openjpeg>       104 - NR-JP2-file3.jp2-compare2base (Failed)
openjpeg>       1188 - NR-DEC-issue414.jp2-110-decode-md5 (Failed)
openjpeg>       1227 - NR-DEC-p1_04.j2k-134-decode-md5 (Failed)
```

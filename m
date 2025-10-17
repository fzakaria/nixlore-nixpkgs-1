From: "Goorzhel" <Goorzhel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gscan2pdf : Build failed (perl5.38.2-gscan2pdf-2.13.3)
Date: Fri, 17 Oct 2025 04:45:37 +0000
Message-ID: <355168.c3413869120@nixpkgs.nixlore.dev>
In-Reply-To: <355168@nixpkgs.nixlore.dev>
References: <355168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355168#issuecomment-3413869120
X-GitHub-Login: Goorzhel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it clear that CMake has to do with this? Nobody has yet pasted the output of the failing test, which is:
```sh
nix log /nix/store/mi6mjsv5x861ki393lsy7skgm7kfaqlf-perl5.40.0-gscan2pdf-2.13.4.drv | sed 's/\r/\n/g' | less
```
```
t/241_threshold.t .............................
t/241_threshold.t ............................. 1/4 WARNING: The convert command is deprecated in IMv7, use "magick" instead of "convert" or "magick convert"

2025/10/17 04:13:35 Undefined units.
2025/10/17 04:13:35 The resolution and page size will probably be wrong.

t/241_threshold.t ............................. 4/4
#   Failed test 'created valid PDF'
#   at t/241_threshold.t line 54.
#                   'Producer:        PDF::Builder 3.025 [see https://github.com/PhilterPaper/Perl-PDF-Builder/blob/master/INFO/SUPPORT]
# Custom Metadata: no
# Metadata Stream: no
# Tagged:          no
# UserProperties:  no
# Suspects:        no
# Form:            none
# JavaScript:      no
# Pages:           1
# Encrypted:       no
# Page size:       5040 x 3312 pts
# Page rot:        0
# File size:       4550 bytes
# Optimized:       no
# PDF version:     1.4
# '
#     doesn't match '(?^:Page size:\s+70 x 46 pts)'
# Looks like you failed 1 test of 4.


t/241_threshold.t ............................. Dubious, test returned 1 (wstat 256, 0x100)
Failed 1/4 subtests
```

The suspicious parts:
> Page size:       5040 x 3312 pts
> doesn't match '(?^:Page size:\s+70 x 46 pts)'

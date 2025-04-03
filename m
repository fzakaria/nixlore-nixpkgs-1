From: "codebam" <codebam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krep: 0.3.4 -> 0.3.6
Date: Thu, 03 Apr 2025 22:46:08 +0000
Message-ID: <395838.c2777156792@nixpkgs.nixlore.dev>
In-Reply-To: <395838@nixpkgs.nixlore.dev>
References: <395838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395838#issuecomment-2777156792
X-GitHub-Login: codebam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested functionality and it seems to work as expected.

```
.cache/nixpkgs-review/pr-395838 via ❄️  impure (review-shell)
❯ seq 1 100000 > /tmp/x; pat=1; LANG= time krep $pat /tmp/x | wc -l; LANG= time rg $pat /tmp/x | wc -l
Warning: Line printing forces single-threaded mode (-t ignored).
1.82user 0.00system 0:01.83elapsed 99%CPU (0avgtext+0avgdata 3104maxresident)k
0inputs+0outputs (0major+396minor)pagefaults 0swaps
40964
0.00user 0.00system 0:00.03elapsed 32%CPU (0avgtext+0avgdata 6084maxresident)k
7591inputs+0outputs (30major+327minor)pagefaults 0swaps
40952

.cache/nixpkgs-review/pr-395838 via ❄️  impure (review-shell) took 2s
❯ seq 1 10000 > /tmp/x && krep '11' /tmp/x | head -n20
Warning: Line printing forces single-threaded mode (-t ignored).
/tmp/x:11
/tmp/x:110
/tmp/x:111
/tmp/x:112
/tmp/x:113
/tmp/x:114
/tmp/x:115
/tmp/x:116
/tmp/x:117
/tmp/x:118
/tmp/x:119
/tmp/x:211
/tmp/x:311
/tmp/x:411
/tmp/x:511
/tmp/x:611
/tmp/x:711
/tmp/x:811
/tmp/x:911
/tmp/x:1011
```

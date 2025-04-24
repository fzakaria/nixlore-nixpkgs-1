From: "codebam" <codebam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krep: 0.4.2 -> 1.1.2
Date: Thu, 24 Apr 2025 21:49:38 +0000
Message-ID: <400876.c2828943851@nixpkgs.nixlore.dev>
In-Reply-To: <400876@nixpkgs.nixlore.dev>
References: <400876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400876#issuecomment-2828943851
X-GitHub-Login: codebam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
.cache/nixpkgs-review/pr-400876 via ❄️  impure (review-shell)
❯ seq 1 100000 > /tmp/x; pat=1; LANG= time krep $pat /tmp/x | wc -l; LANG= time rg $pat /tmp/x | wc -l
0.00user 0.00system 0:00.00elapsed 100%CPU (0avgtext+0avgdata 4744maxresident)k
0inputs+0outputs (0major+962minor)pagefaults 0swaps
40952
0.00user 0.00system 0:00.00elapsed 60%CPU (0avgtext+0avgdata 6696maxresident)k
0inputs+0outputs (0major+344minor)pagefaults 0swaps
40952

.cache/nixpkgs-review/pr-400876 via ❄️  impure (review-shell)
❯ seq 1 10000 > /tmp/x && krep '11' /tmp/x | head -n20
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

Works as expected

From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llvmPackages.bolt: add experimental bolt hook
Date: Wed, 22 Jan 2025 04:35:24 +0000
Message-ID: <375435.c2606275561@nixpkgs.nixlore.dev>
In-Reply-To: <375435@nixpkgs.nixlore.dev>
References: <375435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375435#issuecomment-2606275561
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`hello` with gcc - 77kb binary size:
```
0.00user 0.00system 0:00.00elapsed 0%CPU (0avgtext+0avgdata 1584maxresident)k
4520inputs+0outputs (12major+81minor)pagefaults 0swaps
```

`hello` with llvm - 49kb binary size:
```
0.00user 0.00system 0:00.00elapsed 0%CPU (0avgtext+0avgdata 2640maxresident)k
0inputs+0outputs (0major+95minor)pagefaults 0swaps
```

`hello` with llvm + bolt - 4MB binary size:
```
0.00user 0.00system 0:00.00elapsed 16%CPU (0avgtext+0avgdata 1568maxresident)k
5192inputs+0outputs (19major+91minor)pagefaults 0swaps
```

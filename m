From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_13.compiler-rt-libc: fix python3 setuptools dependency
Date: Mon, 15 Jul 2024 04:26:04 +0000
Message-ID: <327038.c2227679649@nixpkgs.nixlore.dev>
In-Reply-To: <327038@nixpkgs.nixlore.dev>
References: <327038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327038#issuecomment-2227679649
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got the PR down to just the fix for 13. 12 and 14 are all right.

Merging in #327037 to test:

```
nix-build -E 'with (import ./. {}); klee.override { llvmPackages = llvmPackages_12; }'
/nix/store/9ljqkj2c1y8p3vl52fmx9xysw09fvmlg-klee-3.1
nix-build -E 'with (import ./. {}); klee.override { llvmPackages = llvmPackages_13; }'
/nix/store/8n7d7gl6vpv1lab18yj4gghgnpmj3815-klee-3.1
nix-build -E 'with (import ./. {}); klee.override { llvmPackages = llvmPackages_14; }'
/nix/store/07lp006mbzghbg8pm9livgh12za7isza-klee-3.1
```

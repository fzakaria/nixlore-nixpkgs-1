From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] rocmPackages: extend ISA compatibility
Date: Wed, 24 Apr 2024 21:26:03 +0000
Message-ID: <298388.c2075875378@nixpkgs.nixlore.dev>
In-Reply-To: <298388@nixpkgs.nixlore.dev>
References: <298388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298388#issuecomment-2075875378
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on the results of this `nixpkgs-review` run https://github.com/NixOS/nixpkgs/pull/298388#issuecomment-2067633343, I can confirm that no other packages besides `composable_kernel` and `rocblas` are too large for hydra:

```
mschwaig@hydralisk ~/.c/n/pr-298388-9> cd results/
mschwaig@hydralisk ~/.c/n/p/results> du -h --apparent-size --max-depth 0 */ | grep G
3.7G	rocmPackages.composable_kernel/
1.6G	rocmPackages.miopen/
3.1G	rocmPackages.rocblas/
2.1G	rocmPackages.rocfft/
1.5G	rocmPackages.rocsolver/
1.2G	rocmPackages.rocsparse/
```

EDIT: we can address that issue with `rocblas` as mentioned here https://github.com/NixOS/nixpkgs/pull/298388/files/e827673a1648f7165fea35e48fae574dda12dd26#r1578158286 and the same issue in `composable_kernel` is unrelated to this PR (dropping those GPU targets is not enough in that case)

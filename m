From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: mkDerivation rec {} -> mkDerivation (finalAttrs: {})
Date: Mon, 12 May 2025 17:35:28 +0000
Message-ID: <404265.c2873406548@nixpkgs.nixlore.dev>
In-Reply-To: <404265@nixpkgs.nixlore.dev>
References: <404265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404265#issuecomment-2873406548
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xokdvium I ran it locally on my machine using:
```
nix-build ci -A eval.full --max-jobs 4 --cores 10 --arg chunkSize 10000 --arg evalSystems '["x86_64-linux"]'
```

and got the following:
| metric | mean_before | mean_after | mean_diff | mean_%_change | p_value | t_stat |
| - | - | - | - | - | - | - |
| cpuTime | 115.2681 | 106.8348 | -8.4333 | -7.2001 | 0.0165 | -2.9389 |
| envs.bytes | 925552861.6000 | 925551713.6000 | -1148.0000 | -0.0001 | 0.0055 | -3.6279 |
| envs.elements | 66504119.2000 | 66503915.7000 | -203.5000 | -0.0003 | 0.0059 | -3.5819 |
| envs.number | 49189988.5000 | 49190048.5000 | 60.0000 | 0.0001 | 0.0088 | 3.3293 |
| gc.cycles | 11.6000 | 11.6000 | - | - | - | - |
| gc.heapSize | 3469666713.6000 | 3473022156.8000 | 3355443.2000 | 0.1092 | 0.3434 | 1.0000 |
| gc.totalBytes | 6789844592.0000 | 6789853585.6000 | 8993.6000 | 0.0001 | 0.0139 | 3.0436 |
| list.bytes | 253626345.6000 | 253626345.6000 | - | - | - | - |
| list.concats | 4278127.5000 | 4278127.5000 | - | - | - | - |
| list.elements | 31703293.2000 | 31703293.2000 | - | - | - | - |
| nrAvoided | 54848497.6000 | 54848598.9000 | 101.3000 | 0.0002 | 0.0098 | 3.2609 |
| nrExprs | 1839296.7000 | 1839323.6000 | 26.9000 | 0.0013 | 0.0033 | 3.9648 |
| nrFunctionCalls | 45593963.5000 | 45594015.7000 | 52.2000 | 0.0001 | 0.0135 | 3.0626 |
| nrLookups | 21999170.3000 | 21999226.4000 | 56.1000 | 0.0002 | 0.0019 | 4.3436 |
| nrOpUpdateValuesCopied | 100169985.9000 | 100170244.0000 | 258.1000 | 0.0002 | 0.0046 | 3.7408 |
| nrOpUpdates | 4458864.9000 | 4458889.4000 | 24.5000 | 0.0005 | 0.0059 | 3.5828 |
| nrPrimOpCalls | 24918547.0000 | 24918546.0000 | -1.0000 | -0.0000 | 0.0150 | -3.0000 |
| nrThunks | 54128658.5000 | 54128821.5000 | 163.0000 | 0.0003 | 0.0094 | 3.2912 |
| sets.bytes | 2300496825.6000 | 2300502910.4000 | 6084.8000 | 0.0002 | 0.0054 | 3.6377 |
| sets.elements | 135128546.1000 | 135128873.8000 | 327.7000 | 0.0002 | 0.0053 | 3.6504 |
| sets.number | 8652505.5000 | 8652558.1000 | 52.6000 | 0.0006 | 0.0061 | 3.5578 |
| sizes.Attr | 16.0000 | 16.0000 | - | - | - | - |
| sizes.Bindings | 16.0000 | 16.0000 | - | - | - | - |
| sizes.Env | 8.0000 | 8.0000 | - | - | - | - |
| sizes.Value | 24.0000 | 24.0000 | - | - | - | - |
| symbols.bytes | 1649120.6000 | 1649120.6000 | - | - | - | - |
| symbols.number | 124420.9000 | 124420.9000 | - | - | - | - |
| time.cpu | 115.2681 | 106.8348 | -8.4333 | -7.2001 | 0.0165 | -2.9389 |
| time.gc | 26.7496 | 24.0945 | -2.6551 | -9.1998 | 0.0279 | -2.6170 |
| time.gcFraction | 0.2531 | 0.2457 | -0.0074 | -2.0251 | 0.3616 | -0.9612 |
| values.bytes | 1806875584.8000 | 1806879496.8000 | 3912.0000 | 0.0002 | 0.0094 | 3.2912 |
| values.number | 75286482.7000 | 75286645.7000 | 163.0000 | 0.0002 | 0.0094 | 3.2912 |

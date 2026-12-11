From: "kucendro" <kucendro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.grain: skip failing test
Date: Fri, 11 Dec 2026 13:32:13 +0000
Message-ID: <600757.c7622087041@nixpkgs.nixlore.dev>
In-Reply-To: <600757@nixpkgs.nixlore.dev>
References: <600757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600757#issuecomment-7622087041
X-GitHub-Login: kucendro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`test_execution_summary_with_logging` in `grain/_src/python/dataset/dataset_test.py` fails on Hydra as well, and this PR doesn't cover it. In https://hydra.nixos.org/build/356787371 and https://hydra.nixos.org/build/356732723 it is the only failing test (`1 failed, 4746 passed`):
```
AssertionError: Regex didn't match: 'Grain Dataset Execution Summary' not found in "WARNING:absl:Unsupported type for estimating memory usage: <class 'int'>"
```
It looks like the same pytest log-capture problem as `test_execution_summary_with_no_logging`, which is already in `disabledTests`. Could you add it there too?

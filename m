From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.modules: add mkForAllItems
Date: Fri, 24 May 2024 16:17:06 +0000
Message-ID: <314058.c2129924976@nixpkgs.nixlore.dev>
In-Reply-To: <314058@nixpkgs.nixlore.dev>
References: <314058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314058#issuecomment-2129924976
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It'd help to quantify that impact.

Not sure how representative this'll be, but I ran this command before and after the patch:
```
NIX_SHOW_STATS=1 NIX_PATH=nixpkgs=$PWD:nixos-config=/etc/nixos/configuration.nix nix-instantiate '<nixpkgs/nixos>' -A system --eval
```
Selected results:

| | Before | After | Δ |
|--|--:|--:|--|
|`cpuTime`| 5.008959770202637 | 5.019791126251221 | +0.22%
|`envs.bytes`| 191776744 | 192550400 | +0.4%
|`envs.elements`| 9965909 | 10008938 | +0.43%
|`envs.number`| 7003092 | 7029931 |  +0.38%
|`gc.totalBytes`| 1315467280 | 1318265568 | +0.21%
|`list.bytes`| 19593080 | 19662352 | +0.35%
|`list.concats`| 375631 | 382919 | +1.9%
|`list.elements`| 2449135 | 2457794 | +0.35%
|`nrFunctionCalls`| 6312840 | 6334283 | +0.34%
|`nrThunks`| 10340995 | 10380775 | +0.38%
|`sets.bytes`| 480846832 | 481106752 | +0.054%
|`sets.elements`| 28250011 | 28260856 | +0.038%
|`sets.number`| 1802916 | 1808316 | +0.3%
|`values.bytes`| 362088648 | 363302568 |  +0.34%
|`values.number`| 15087027 | 15137607 | +0.34%

From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.evalModules: add graph attribute
Date: Sun, 08 Jun 2025 09:25:01 +0000
Message-ID: <403839.c2953809111@nixpkgs.nixlore.dev>
In-Reply-To: <403839@nixpkgs.nixlore.dev>
References: <403839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403839#issuecomment-2953809111
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since our CI only performs a nixpkgs evaluation, for this PR it would be nice to also include a full nixos evaluation comparison.
Which is what I did manually to support this PR:

Before: `98ce1f5ab866f073a94bfa7b0408f83c926a6202` (master @  Fri Jun 6 09:57:21 2025 +0200)
After:  `4cae774beb0bf838e8380b33317d6573b9bd0ba0` (this PR )
Expr: 

```nix
nixos = import ./nixos/lib/eval-config.nix {
  modules = [
    {
      fileSystems."/".device = "/dev/null";
      boot.loader.systemd-boot.enable = true;
    }
    {
      nixpkgs.system = "x86_64-linux";
    }
  ];
};
```

Command: `NIX_SHOW_STATS=1 NIX_SHOW_STATS_PATH=stats_after.json nix-instantiate ./test.nix -A 'nixos.config.system.build.toplevel' --eval-only > /dev/null`

Note: CPU, and time is noisy, but i.e. `nrThunks` should be reliably reproducible on your system.
 
| Key | Before | After | Δ Abs | Δ % |
|-----|--------|-------|-------|------|
| cpuTime | 2.150998 | 2.760706 | 0.609708 | 28.345345% |
| envs.bytes | 101835320 | 102368096 | 532776 | 0.523174% |
| envs.elements | 7267506 | 7304057 | 36551 | 0.502937% |
| envs.number | 5461909 | 5491955 | 30046 | 0.550101% |
| gc.cycles | 3 | 3 | 0 | 0.000000% |
| gc.heapSize | 503767040 | 520544256 | 16777216 | 3.330352% |
| gc.totalBytes | 756090320 | 757450912 | 1360592 | 0.179951% |
| list.bytes | 13065432 | 13068024 | 2592 | 0.019839% |
| list.concats | 163321 | 163334 | 13 | 0.007960% |
| list.elements | 1633179 | 1633503 | 324 | 0.019839% |
| nrAvoided | 5469102 | 5495155 | 26053 | 0.476367% |
| nrExprs | 1389685 | 1390106 | 421 | 0.030295% |
| nrFunctionCalls | 4813837 | 4837405 | 23568 | 0.489589% |
| nrLookups | 2809486 | 2816136 | 6650 | 0.236698% |
| nrOpUpdateValuesCopied | 10619533 | 10619952 | 419 | 0.003946% |
| nrOpUpdates | 327979 | 327945 | -34 | -0.010367% |
| nrPrimOpCalls | 2224074 | 2224614 | 540 | 0.024280% |
| nrThunks | 6345976 | 6365930 | 19954 | 0.314435% |
| sets.bytes | 267236128 | 267395280 | 159152 | 0.059555% |
| sets.elements | 15401395 | 15409077 | 7682 | 0.049879% |
| sets.number | 1300863 | 1303128 | 2265 | 0.174115% |
| sizes.Attr | 16 | 16 | 0 | 0.000000% |
| sizes.Bindings | 16 | 16 | 0 | 0.000000% |
| sizes.Env | 8 | 8 | 0 | 0.000000% |
| sizes.Value | 24 | 24 | 0 | 0.000000% |
| symbols.bytes | 1019925 | 1020225 | 300 | 0.029414% |
| symbols.number | 84364 | 84387 | 23 | 0.027263% |
| time.cpu | 2.150998 | 2.760706 | 0.609708 | 28.345345% |
| time.gc | 0.475000 | 0.615000 | 0.140000 | 29.473684% |
| time.gcFraction | 0.220828 | 0.222769 | 0.001941 | 0.879143% |
| values.bytes | 249627336 | 250148856 | 521520 | 0.208919% |
| values.number | 10401139 | 10422869 | 21730 | 0.208919% |

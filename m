From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib.modules: init types checkAndMerge to allow adding 'valueMeta'
Date: Fri, 06 Jun 2025 15:46:09 +0000
Message-ID: <391544.rc2132437055@nixpkgs.nixlore.dev>
In-Reply-To: <391544.rc2118149839@nixpkgs.nixlore.dev>
References: <391544@nixpkgs.nixlore.dev> <391544.rc2118149839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391544#discussion_r2132437055
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -1387,17 +1418,48 @@ let
> [...]
> +                        inherit headError;
> +                      };
> +                      headError = "The option `${showOption loc}` is neither a value of type `${t1.description}` nor `${t2.description}`, Definition values: ${showDefs defs}";
> +                      value = null;
> +                    };
> +              in
> +              checkedAndMerged;
> +          };

For completeness, the full benefit of maintaining v1 in parallel

Expand Full Report
| Key | Before | After | Δ Abs | Δ % |
|-----|--------|-------|-------|------|
| cpuTime | 2.545132 | 2.307093 | -0.238039 | -9.352718% |
| envs.bytes | 102970328 | 102963904 | -6424 | -0.006239% |
| envs.elements | 7379555 | 7378442 | -1113 | -0.015082% |
| envs.number | 5491736 | 5492046 | 310 | 0.005645% |
| gc.cycles | 3 | 3 | 0 | 0.000000% |
| gc.heapSize | 520548352 | 520548352 | 0 | 0.000000% |
| gc.totalBytes | 762805456 | 762727040 | -78416 | -0.010280% |
| list.bytes | 13067080 | 13064440 | -2640 | -0.020203% |
| list.concats | 163424 | 163359 | -65 | -0.039774% |
| list.elements | 1633385 | 1633055 | -330 | -0.020203% |
| nrAvoided | 5493021 | 5492924 | -97 | -0.001766% |
| nrExprs | 1389982 | 1390050 | 68 | 0.004892% |
| nrFunctionCalls | 4831340 | 4832030 | 690 | 0.014282% |
| nrLookups | 2853146 | 2854482 | 1336 | 0.046826% |
| nrOpUpdateValuesCopied | 10638789 | 10639965 | 1176 | 0.011054% |
| nrOpUpdates | 328043 | 328127 | 84 | 0.025606% |
| nrPrimOpCalls | 2224533 | 2224264 | -269 | -0.012092% |
| nrThunks | 6452566 | 6450775 | -1791 | -0.027756% |
| sets.bytes | 269059248 | 269077040 | 17792 | 0.006613% |
| sets.elements | 15500355 | 15501483 | 1128 | 0.007277% |
| sets.number | 1315848 | 1315832 | -16 | -0.001216% |
| sizes.Attr | 16 | 16 | 0 | 0.000000% |
| sizes.Bindings | 16 | 16 | 0 | 0.000000% |
| sizes.Env | 8 | 8 | 0 | 0.000000% |
| sizes.Value | 24 | 24 | 0 | 0.000000% |
| symbols.bytes | 1020031 | 1020038 | 7 | 0.000686% |
| symbols.number | 84372 | 84373 | 1 | 0.001185% |
| time.cpu | 2.545132 | 2.307093 | -0.238039 | -9.352718% |
| time.gc | 0.740000 | 0.509000 | -0.231000 | -31.216216% |
| time.gcFraction | 0.290751 | 0.220624 | -0.070127 | -24.119309% |
| values.bytes | 252297720 | 252247224 | -50496 | -0.020014% |
| values.number | 10512405 | 10510301 | -2104 | -0.020014% |

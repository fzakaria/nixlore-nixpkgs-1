From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib.modules: init types checkAndMerge to allow adding 'valueMeta'
Date: Fri, 20 Jun 2025 12:07:28 +0000
Message-ID: <391544.c2991287336@nixpkgs.nixlore.dev>
In-Reply-To: <391544@nixpkgs.nixlore.dev>
References: <391544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391544#issuecomment-2991287336
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Closing in on solutions.
> > Lack of `check` handling is a bug, and the performance situation is unclear to me; see review comments.
> 
> Noted, thanks for the heads up, i'll try to run a more complete performance diagnosis tomorrow.

Okay i'll just call this a day for now. Turns out migrating stuff ahead of time is more complicated than expected.
I just migrated `str` `int` `bool` to see how performance is affected by that.

I run the same plain nixos system comparison against master

I did 10 runs with hyperfine with 1 warmup to eliminate influence of noise a bit and also get a bit more reliable numbers. It seems cpu time is still super noisy so don't look at that. :/

I marked numbers that seemed to have increased by much in bold to make visual parsing easier.

| Key | Before (μ ± SEM) | After (μ ± SEM) | Δ Abs | Δ % |
|-----|------------------|-----------------|--------|------|
| cpuTime | 2.394286 ± 0.049176 | 2.449566 ± 0.032263 | 0.055280 | 2.31% |
| envs.bytes | 101900160.000000 ± 0.000000 | 104124152.000000 ± 0.000000 | 2223992.000000 | 2.18% |
| envs.elements | 7272058.000000 ± 0.000000 | 7476557.000000 ± 0.000000 | 204499.000000 | 2.81% |
| envs.number | 5465462.000000 ± 0.000000 | 5538962.000000 ± 0.000000 | 73500.000000 | 1.34% |
| gc.cycles | 3.000000 ± 0.000000 | 3.000000 ± 0.000000 | 0.000000 | 0.00% |
| gc.heapSize | 503771136.000000 ± 0.000000 | 537321472.000000 ± 0.000000 | 33550336.000000 | **6.66%**  |
| gc.totalBytes | 753536827.636364 ± 1965.247554 | 769930410.181818 ± 1807.581960 | 16393582.545455 | **2.18%** |
| list.bytes | 13061200.000000 ± 0.000000 | 13066256.000000 ± 0.000000 | 5056.000000 | 0.04% |
| list.concats | 162866.000000 ± 0.000000 | 163565.000000 ± 0.000000 | 699.000000 | 0.43% |
| list.elements | 1632650.000000 ± 0.000000 | 1633282.000000 ± 0.000000 | 632.000000 | 0.04% |
| nrAvoided | 5470851.000000 ± 0.000000 | 5557005.000000 ± 0.000000 | 86154.000000 | 1.57% |
| nrExprs | 1393659.000000 ± 0.000000 | 1390207.000000 ± 0.000000 | -3452.000000 | -0.25% |
| nrFunctionCalls | 4815361.000000 ± 0.000000 | 4869085.000000 ± 0.000000 | 53724.000000 | 1.12% |
| nrLookups | 2809410.000000 ± 0.000000 | 2904323.000000 ± 0.000000 | 94913.000000 | **3.38%** |
| nrOpUpdateValuesCopied | 10362492.000000 ± 0.000000 | 10646159.000000 ± 0.000000 | 283667.000000 | 2.74% |
| nrOpUpdates | 326600.000000 ± 0.000000 | 328735.000000 ± 0.000000 | 2135.000000 | 0.65% |
| nrPrimOpCalls | 2221002.000000 ± 0.000000 | 2261891.000000 ± 0.000000 | 40889.000000 | 1.84% |
| nrThunks | 6338865.000000 ± 0.000000 | 6540616.000000 ± 0.000000 | 201751.000000 | **3.18%** |
| sets.bytes | 263113392.000000 ± 0.000000 | 270533680.000000 ± 0.000000 | 7420288.000000 | 2.82% |
| sets.elements | 15142167.000000 ± 0.000000 | 15568226.000000 ± 0.000000 | 426059.000000 | 2.81% |
| sets.number | 1302420.000000 ± 0.000000 | 1340129.000000 ± 0.000000 | 37709.000000 | **2.90%** |
| sizes.Attr | 16.000000 ± 0.000000 | 16.000000 ± 0.000000 | 0.000000 | 0.00% |
| sizes.Bindings | 16.000000 ± 0.000000 | 16.000000 ± 0.000000 | 0.000000 | 0.00% |
| sizes.Env | 8.000000 ± 0.000000 | 8.000000 ± 0.000000 | 0.000000 | 0.00% |
| sizes.Value | 24.000000 ± 0.000000 | 24.000000 ± 0.000000 | 0.000000 | 0.00% |
| symbols.bytes | 1023915.000000 ± 0.000000 | 1020086.000000 ± 0.000000 | -3829.000000 | -0.37% |
| symbols.number | 84692.000000 ± 0.000000 | 84378.000000 ± 0.000000 | -314.000000 | -0.37% |
| time.cpu | 2.394286 ± 0.049176 | 2.449566 ± 0.032263 | 0.055280 | 2.31% |
| time.gc | 0.509727 ± 0.020186 | 0.512000 ± 0.007591 | 0.002273 | 0.45% |
| time.gcFraction | 0.212417 ± 0.004992 | 0.209011 ± 0.001317 | -0.003406 | -1.60% |
| values.bytes | 249886032.000000 ± 0.000000 | 254444688.000000 ± 0.000000 | 4558656.000000 | 1.82% |
| values.number | 10411918.000000 ± 0.000000 | 10601862.000000 ± 0.000000 | 189944.000000 | 1.82% |

Also note that this is not what this PR would add. Its only to get a sense what would be added when we start migrating all the  types. I think we can do some optimizations with how i migrated the things, but we also need to migrate some more types, like `functionTo` `nullOr`, `pathWith` (which has an extensive check) and so on.

Ultimately if we decide to use v2 merge for every type that means merge - which returns the value - adds one more attribute set for every value, for the added benefit, that we can return errors directly beneath it.

We could then remove the currently seperate `check` and the `v1` merge, which would free up hopefully around the same amount that got added?

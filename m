From: "motiejus" <motiejus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] compressDrv and compressDrvWeb follow up
Date: Thu, 08 Aug 2024 07:12:29 +0000
Message-ID: <332752.c2275110390@nixpkgs.nixlore.dev>
In-Reply-To: <332752@nixpkgs.nixlore.dev>
References: <332752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332752#issuecomment-2275110390
X-GitHub-Login: motiejus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > * compression level is unclear. `zopfi` and `brotli` default to max, but with `zstd` it's different -- should we use 3? 6? 19? 22? Ultra? Higher decompression levels require more memory.
> 
> We don't set any levels on the other compression tools, just stick to the default which should be good enough.

zopfli and brotli default to max compression level, because they are designed for fast decompression. `zstd` is balancing both, so it's default is very low.

Here is brotli vs `zstd -19` from my [last experiment](https://jakstys.lt/2024/web-compression/) (compression ratio is only 4% different):


| Command | Mean [ms] | Min [ms] | Max [ms] | Relative |
|:---|---:|---:|---:|---:|
| `./zstd-19` | 10.7 ± 0.5 | 9.7 | 14.6 | 1.00 |
| `./brotli` | 15.1 ± 0.5 | 14.2 | 18.2 | 1.41 ± 0.08 |


```
Benchmark 1 (460 runs): ./zstd-19
  measurement          mean ± σ            min … max           outliers         delta
  wall_time          10.8ms ±  465us    9.94ms … 14.0ms         19 ( 4%)        0%
  peak_rss           12.5MB ± 86.9KB    12.2MB … 12.7MB          1 ( 0%)        0%
  cpu_cycles         30.6M  ±  919K     29.7M  … 36.3M          41 ( 9%)        0%
  instructions       88.4M  ± 12.6K     88.4M  … 88.5M          11 ( 2%)        0%
  cache_references   1.80M  ± 22.2K     1.76M  … 2.01M          26 ( 6%)        0%
  cache_misses        188K  ± 3.66K      179K  …  222K           7 ( 2%)        0%
  branch_misses       346K  ± 1.02K      344K  …  352K          24 ( 5%)        0%
Benchmark 2 (328 runs): ./brotli
  measurement          mean ± σ            min … max           outliers         delta
  wall_time          15.2ms ±  488us    14.3ms … 18.9ms         22 ( 7%)        💩+ 40.5% ±  0.6%
  peak_rss           12.0MB ± 91.4KB    11.8MB … 12.2MB          0 ( 0%)        ⚡-  3.7% ±  0.1%
  cpu_cycles         52.6M  ±  575K     51.6M  … 58.9M          11 ( 3%)        💩+ 71.7% ±  0.4%
  instructions        101M  ± 13.1K      101M  …  101M          10 ( 3%)        💩+ 14.5% ±  0.0%
  cache_references   1.95M  ± 75.4K     1.92M  … 3.25M          10 ( 3%)        💩+  8.3% ±  0.4%
  cache_misses        161K  ± 2.37K      153K  …  180K           5 ( 2%)        ⚡- 14.7% ±  0.2%
  branch_misses       898K  ±  869       895K  …  902K           8 ( 2%)        💩+159.6% ±  0.0%
```

As far as API goes, I think I may reverse the direction: the possible incarnations of `find` are unbounded, so wrapping them all can be futile. Please give me some time to think/experiment about it. I would like to see how a `find`-centric file filtering approach throughout would look like.

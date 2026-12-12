From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octavePackages.datatypes: 1.6.2 -> 1.6.3
Date: Sat, 12 Dec 2026 17:54:42 +0000
Message-ID: <601167.c7656909562@nixpkgs.nixlore.dev>
In-Reply-To: <601167@nixpkgs.nixlore.dev>
References: <601167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601167#issuecomment-7656909562
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## ❌ `nixpkgs-review` result
> 
> Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))
> 
> Command: `nixpkgs-review pr 601167` Commit: [`012531888ad6b93df9e32f264b42d2527b6a4454`](https://github.com/NixOS/nixpkgs/commit/012531888ad6b93df9e32f264b42d2527b6a4454) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/012531888ad6b93df9e32f264b42d2527b6a4454..pull/601167/head)) Merge: [`cb7c06b405c51ef844f6807f018546be8ce55da8`](https://github.com/NixOS/nixpkgs/commit/cb7c06b405c51ef844f6807f018546be8ce55da8)
> 
> Triggered by @sikmir (688044) Logs: https://github.com/sikmir/nixpkgs-review-gha/actions/runs/48990173321/attempts/1
> ### `aarch64-linux`
> ✅ 5 packages built:
> 
> 
> ### `aarch64-darwin` (sandbox = relaxed)
> ❌ 5 packages failed to build:

I don't know why aarch64-darwin failed to build. But looking at the logs, it looks like gnuplot is the source.
```
 error: builder for '/nix/store/gccifrcvhqa0w95h9q5crszrxa025n1k-gnuplot-6.0.6.drv' failed to produce output path for output 'info' at "/nix/store/r8zkbw3yrr6zgvwvjg10yh00i3fi0yqh-gnuplot-6.0.6-info"
  error: Cannot build '/nix/store/ym0svnz5liffrz3i1imd6afi5zb0w8c7-octave-11.3.0.drv'.
         Reason: 1 dependency failed.
         Output paths:
           /nix/store/15yb6wv8fq9v3vkaw9v9wjs8286h1d1z-octave-11.3.0
  error: Cannot build '/nix/store/kvxpipkmm2dj8ysv16ai0c7hy2mf3p0x-octave-11.3.0-datatypes-1.6.3.drv'.
         Reason: 1 dependency failed.
         Output paths:
           /nix/store/jb9fvd1y5yv9kfnli8pbhy4kl90zycaq-octave-11.3.0-datatypes-1.6.3
  error: Cannot build '/nix/store/pqk3942x9m7ykqqdkxjbnpvfgibc4mwg-octave-11.3.0-io-2.7.2.drv'.
         Reason: 1 dependency failed.
         Output paths:
           /nix/store/k37px8xlm372j3nzsqm8bqj6pknqfs5p-octave-11.3.0-io-2.7.2
  error: Cannot build '/nix/store/a810sbg5n90cfhhh7zyjq5s9ih8ym8pp-octave-11.3.0-netcdf-1.0.21.drv'.
         Reason: 1 dependency failed.
         Output paths:
           /nix/store/930nk7rslpp062h8m2qw34idik7cwd54-octave-11.3.0-netcdf-1.0.21
  error: Cannot build '/nix/store/8ixhmjpl2q5089w88hwr07s0dmxba6sl-octave-11.3.0-struct-1.0.18.drv'.
         Reason: 1 dependency failed.
         Output paths:
           /nix/store/j6qwh566ih2l7s7m0dc6s0yzaw6fykgh-octave-11.3.0-struct-1.0.18
  error: Cannot build '/nix/store/zf9mdiqq2f43mwh7w76h22adx74cxhbl-octave-11.3.0-statistics-2.1.4.drv'.
         Reason: 3 dependencies failed.
         Output paths:
           /nix/store/931b44pjsa1p7csiyfg9p1v468hxadc3-octave-11.3.0-statistics-2.1.4
  error: Cannot build '/nix/store/kvxpipkmm2dj8ysv16ai0c7hy2mf3p0x-octave-11.3.0-datatypes-1.6.3.drv'.
         Reason: 1 dependency failed.
         Output paths:
           /nix/store/jb9fvd1y5yv9kfnli8pbhy4kl90zycaq-octave-11.3.0-datatypes-1.6.3
  error: Cannot build '/nix/store/ngiz9kgl0mnjdgwr98cnrny8blzbnall-octave-11.3.0-financial-0.5.4.drv'.
         Reason: 4 dependencies failed.
         Output paths:
           /nix/store/n39z0gj494xn7gdqrd2yvm6d80ymn9ws-octave-11.3.0-financial-0.5.4
  error: Cannot build '/nix/store/jnnp6q3pq68m6vdq20zwjw489j7j4m25-octave-11.3.0-ncarray-1.0.6.drv'.
         Reason: 3 dependencies failed.
         Output paths:
           /nix/store/s1vn2wlpvirq0k4g4pdfqfvg2wndrsij-octave-11.3.0-ncarray-1.0.6
  error: Cannot build '/nix/store/ncxm667idr5qiwxd2r6d1garnsj19sr3-octave-11.3.0-optim-1.6.3.drv'.
         Reason: 3 dependencies failed.
         Output paths:
           /nix/store/zbrq7jmnc5vpaxavj9d24nay594qqyy1-octave-11.3.0-optim-1.6.3
  error: Cannot build '/nix/store/zf9mdiqq2f43mwh7w76h22adx74cxhbl-octave-11.3.0-statistics-2.1.4.drv'.
         Reason: 3 dependencies failed.
         Output paths:
           /nix/store/931b44pjsa1p7csiyfg9p1v468hxadc3-octave-11.3.0-statistics-2.1.4
```

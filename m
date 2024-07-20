From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rebuild policy for tiny packages is unclear
Date: Sat, 20 Jul 2024 22:37:56 +0000
Message-ID: <288515.c2241319696@nixpkgs.nixlore.dev>
In-Reply-To: <288515@nixpkgs.nixlore.dev>
References: <288515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288515#issuecomment-2241319696
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EDIT: added more links about "number of rebuilds".

> Extrapolating from a few spot-checks tells me that my NAS CPU (Celeron J4105) would be able to build all of them in less than a day in a local build scenario. 

Adding another data point here.
- Building all 6k `emacsPackages` locally on a intel i9-9900K CPU takes **only 36 minutes**.  If sources are already downloaded, it only takes 30 minutes.
- Compressing the built packages using `compression=xz&compression-level=9` takes **26 minutes**.  The compressed size is 1.8 GB.
- Compressing the built packages using `compression=zstd&compression-level=9` takes **only 3 minutes**.  The compressed size is 2.3 GB.
---

It is possible that hydra takes more time to build `emacsPackages`.  However, I do not believe the build time is too long for `emacsPackages` bump to go to the master branch.  I suggest measuring the real build time for `emacsPackages` on hydra first.  If the real build time is indeed too long, I would like to help improving that.

That being said, is it the real build time on hydra or just the number (6k) of jobs that causes `emacsPackages` bump to be asked to go through staging cycles?  I ask this because only the number is [mentioned][1] when @vcunat asks `emacsPackages` bumps to go through staging cycles.  Other mentions of just number of rebuidls are:
- https://github.com/NixOS/nixpkgs/pull/270558#issuecomment-1845883320
- https://github.com/NixOS/nixpkgs/pull/272785#issue-2031652634
- https://github.com/NixOS/nixpkgs/pull/272785#issuecomment-1846430337

Also, rfc26 seems to [equal mass-rebuilds to large number of rebuilds][2], which I do not agree with.

[1]: https://github.com/NixOS/nixpkgs/pull/188110#issuecomment-1227421839
[2]: https://github.com/NixOS/rfcs/blob/master/rfcs/0026-staging-workflow.md#drawbacks

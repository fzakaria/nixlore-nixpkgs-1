From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glog: 0.6.0 -> 0.7.1
Date: Sun, 23 Jun 2024 14:54:48 +0000
Message-ID: <289608.c2185021546@nixpkgs.nixlore.dev>
In-Reply-To: <289608@nixpkgs.nixlore.dev>
References: <289608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289608#issuecomment-2185021546
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started building the direct dependents of `glog` using:
```sh
nix-build --no-out-link $(nix-store -q --referrers $(nix-instantiate -A glog)) --keep-going
```
Failures:

## `folly-2024.03.11.00`
```
In file included from /build/source/folly/CancellationToken-inl.h:23,
                 from /build/source/folly/CancellationToken.h:365,
                 from /build/source/folly/CancellationToken.cpp:17:
/nix/store/9y0cswrb58vw8vshmi14mrs4v9lqs25c-glog-0.7.1/include/glog/logging.h:60:4: error: #error <glog/logging.h> was not included correctly. See the documentation for how to consume the library.
   60 | #  error <glog/logging.h> was not included correctly. See the documentation for how to consume the library.
      |    ^~~~~
```
Looks like:

* https://github.com/facebook/folly/issues/2171

I commented there that AUR has a patch, applying that here fixes that.

It further needed this patch I made:

* https://github.com/facebook/folly/pull/2245

I pushed 2 patches into this PR that fixes those. I hope that works with `r-ryantm`'s workflows.

## Other failed packages
```
caffe-1.0
dwarfs-0.9.9
gnss-sdr-0.0.19.1
lomiri-download-manager-0.1.3
mir-2.15.0
natron-2.5.0
python3.11-opensfm-unstable-2023-12-09
python3.12-opensfm-unstable-2023-12-09
trust-store-2.0.2
```
Many of them have similar error messages as `folly` had.

See also:

* https://github.com/conda-forge/glog-feedstock/issues/26#issuecomment-1968960925
* `dwarfs` vendors `folly` as a git submodule (used in nixpkgs) and fails despite an apparent upstream fix:
  * https://github.com/mhx/dwarfs/issues/201#issuecomment-1961885501
  * This is because nixpkgs accidentally packages an old version under a new version number:
    * https://github.com/NixOS/nixpkgs/pull/312656#discussion_r1650100776
      PR I made to fix that:
      * https://github.com/NixOS/nixpkgs/pull/321996

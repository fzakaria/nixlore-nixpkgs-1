From: "tko" <tko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] volk: 3.0.0 -> 3.1.2
Date: Sun, 28 Jul 2024 16:31:28 +0000
Message-ID: <330477.c2254573818@nixpkgs.nixlore.dev>
In-Reply-To: <330477@nixpkgs.nixlore.dev>
References: <330477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330477#issuecomment-2254573818
X-GitHub-Login: tko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 330477` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- gnuradio3_8Packages.ais

  2 packages failed to build:

- sigdigger
- suscan

  14 packages built:

- gnuradio
- gnuradio3_8
- gnuradio3_8Minimal
- gnuradio3_8Packages.grnet
- gnuradio3_8Packages.osmosdr
- gnuradio3_8Packages.osmosdr.dev
- gnuradio3_8Packages.rds
- gnuradioMinimal
- gnuradioPackages.osmosdr
- gnuradioPackages.osmosdr.dev
- sdrpp
- sigutils
- suwidgets
- volk

The build error looks to have been `suscan`, dependency of `sigdigger`
```
-- Could NOT find ZLIB (missing: ZLIB_LIBRARY) (found version "1.2.11")
[..]
CMake Error: The following variables are used in this project, but they are set to NOTFOUND.
Please set them or make sure they are set and tested correctly in the CMake files:
ZLIB_LIBRARY
    linked by target "suscan" in directory /tmp/nix-build-suscan-unstable-2022-07-05.drv-0/source
```

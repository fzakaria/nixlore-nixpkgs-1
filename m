From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnulib: Fix path to perl in prefix-gnulib-mk
Date: Sun, 14 Jan 2024 18:37:53 +0000
Message-ID: <274161.c1891036109@nixpkgs.nixlore.dev>
In-Reply-To: <274161@nixpkgs.nixlore.dev>
References: <274161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274161#issuecomment-1891036109
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 274161` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build:

- idutils (succeeds on hydra <https://hydra.nixos.org/build/246200515>)
- rocmPackages.migraphx (rocmPackages_5.migraphx) (fails on hydra <https://hydra.nixos.org/build/246271859>)
- rocmPackages.mivisionx (rocmPackages.mivisionx-hip ,rocmPackages_5.mivisionx ,rocmPackages_5.mivisionx-hip) (fails on hydra <https://hydra.nixos.org/build/246374476>)
- rocmPackages.mivisionx-cpu (rocmPackages_5.mivisionx-cpu) (fails on hydra <https://hydra.nixos.org/build/246367018>)
- rocmPackages.mivisionx-opencl (rocmPackages_5.mivisionx-opencl) (fails on hydra <https://hydra.nixos.org/build/246364895>)

  27 packages built:

- gnu-pw-mgr
- gnulib
- lbzip2
- lua51Packages.lrexlib-gnu
- luaPackages.lrexlib-gnu (lua52Packages.lrexlib-gnu)
- lua53Packages.lrexlib-gnu
- lua54Packages.lrexlib-gnu
- luajitPackages.lrexlib-gnu
- python310Packages.condaInstallHook
- python310Packages.torchWithRocm
- python310Packages.torchWithRocm.cxxdev
- python310Packages.torchWithRocm.dev
- python310Packages.torchWithRocm.dist
- python310Packages.torchWithRocm.lib
- python311Packages.condaInstallHook
- python311Packages.torchWithRocm
- python311Packages.torchWithRocm.cxxdev
- python311Packages.torchWithRocm.dev
- python311Packages.torchWithRocm.dist
- python311Packages.torchWithRocm.lib
- rocmPackages.miopen (rocmPackages.miopen-hip ,rocmPackages_5.miopen ,rocmPackages_5.miopen-hip)
- rocmPackages.miopen-opencl (rocmPackages_5.miopen-opencl)
- surf-display
- wget2
- wget2.dev
- wget2.lib
- xprintidle-ng

from idutils build log:
```
FAIL: test-update-copyright.sh
```
idutils seems to perform many gnulib tests, does it assume a specific/vendored gnulib @gfrascadorio?

EDIT: the tests seems to test `build-aux/update-copyright`, which now spits out the following warnings:
```
$ results/gnulib/build-aux/update-copyright
Use of uninitialized value $_ in pattern match (m//) at results/gnulib/build-aux/update-copyright line 171.
Use of uninitialized value $_ in pattern match (m//) at results/gnulib/build-aux/update-copyright line 177.
Use of uninitialized value $ARGV in concatenation (.) or string at results/gnulib/build-aux/update-copyright line 293.
: warning: copyright statement not found
```

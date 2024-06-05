From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnulib: Fix path to perl in prefix-gnulib-mk
Date: Wed, 05 Jun 2024 18:32:19 +0000
Message-ID: <274161.c2150703443@nixpkgs.nixlore.dev>
In-Reply-To: <274161@nixpkgs.nixlore.dev>
References: <274161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274161#issuecomment-2150703443
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lib.getBin` makes sense, but `lib.getExe` might be the better option.

Result of `nixpkgs-review pr 274161` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- rocmPackages.migraphx
- rocmPackages.mivisionx
- rocmPackages.mivisionx-cpu
- rocmPackages.mivisionx-hip
- rocmPackages_6.migraphx
- rocmPackages_6.mivisionx
- rocmPackages_6.mivisionx-cpu
- rocmPackages_6.mivisionx-hip

  14 packages failed to build:

- idutils
- python311Packages.torchWithRocm
- python311Packages.torchWithRocm.cxxdev
- python311Packages.torchWithRocm.dev
- python311Packages.torchWithRocm.dist
- python311Packages.torchWithRocm.lib
- python312Packages.torchWithRocm
- python312Packages.torchWithRocm.cxxdev
- python312Packages.torchWithRocm.dev
- python312Packages.torchWithRocm.dist
- python312Packages.torchWithRocm.lib
- rocmPackages_5.mivisionx (rocmPackages_5.mivisionx-hip)
- rocmPackages_5.mivisionx-cpu
- rocmPackages_5.mivisionx-opencl

  20 packages built:

- gnu-pw-mgr
- gnulib
- lbzip2
- lua51Packages.lrexlib-gnu
- luaPackages.lrexlib-gnu (lua52Packages.lrexlib-gnu)
- lua53Packages.lrexlib-gnu
- lua54Packages.lrexlib-gnu
- luajitPackages.lrexlib-gnu
- python311Packages.condaInstallHook
- python312Packages.condaInstallHook
- rocmPackages.miopen (rocmPackages.miopen-hip ,rocmPackages_6.miopen ,rocmPackages_6.miopen-hip)
- rocmPackages_5.migraphx
- rocmPackages_5.miopen (rocmPackages_5.miopen-hip)
- rocmPackages_5.miopen-opencl
- surf-display
- wget2
- wget2.dev
- wget2.lib
- xprintidle-ng
- zluda

idutils still fails.
```
$ results/gnulib/build-aux/update-copyright
Use of uninitialized value $_ in pattern match (m//) at results/gnulib/build-aux/update-copyright line 171.
Use of uninitialized value $_ in pattern match (m//) at results/gnulib/build-aux/update-copyright line 177.
Use of uninitialized value $ARGV in concatenation (.) or string at results/gnulib/build-aux/update-copyright line 293.
: warning: copyright statement not found
```
the other failures also fail on hydra

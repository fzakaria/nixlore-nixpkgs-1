From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnulib: Fix path to perl in prefix-gnulib-mk
Date: Thu, 11 Jan 2024 21:54:57 +0000
Message-ID: <274161.c1888030543@nixpkgs.nixlore.dev>
In-Reply-To: <274161@nixpkgs.nixlore.dev>
References: <274161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274161#issuecomment-1888030543
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 274161` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  32 packages built:

- gnu-pw-mgr
- gnulib
- idutils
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
- rocmPackages.migraphx (rocmPackages_5.migraphx)
- rocmPackages.miopen (rocmPackages.miopen-hip ,rocmPackages_5.miopen ,rocmPackages_5.miopen-hip)
- rocmPackages.miopen-opencl (rocmPackages_5.miopen-opencl)
- rocmPackages.mivisionx (rocmPackages.mivisionx-hip ,rocmPackages_5.mivisionx ,rocmPackages_5.mivisionx-hip)
- rocmPackages.mivisionx-cpu (rocmPackages_5.mivisionx-cpu)
- rocmPackages.mivisionx-opencl (rocmPackages_5.mivisionx-opencl)
- surf-display
- wget2
- wget2.dev
- wget2.lib
- xprintidle-ng

Shebang is properly patched as intended, and the executable seems to work. LGTM

This seems to produce the only in-store reference to perl, which means the package previously was non-hermetic. There are other occurrences of files which tries to `exec` into perl from `sh`, if this is the direction you want to go, please patch them as well
```
build-aux/useless-if-before-free
build-aux/update-copyright
build-aux/gitlog-to-changelog
build-aux/announce-gen
```

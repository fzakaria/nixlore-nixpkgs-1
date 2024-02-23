From: "philipp-baumann" <philipp-baumann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] rPackages.hdf5r: fix compile error
Date: Fri, 23 Feb 2024 22:56:04 +0000
Message-ID: <291004.c1962105794@nixpkgs.nixlore.dev>
In-Reply-To: <291004@nixpkgs.nixlore.dev>
References: <291004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291004#issuecomment-1962105794
X-GitHub-Login: philipp-baumann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

confirm `nix-build --pure -A rPackages.rhdf5` compiles successfully on this PR for `darwin-aarch64`

```sh
# ...
/nix/store/k687y4hiraslz65qz8pli1wb5wmcabvn-clang-wrapper-16.0.6/bin/c++ -std=gnu++17 -dynamiclib -Wl,-headerpad_max_install_names -undefined dynamic_lookup -L/nix/store/1hfs8ylpsyfrrakhyvskr4dgycd0l16c-R-4.3.2/lib/R/lib -L/nix/store/hi4fialjfb9wd2f5al4vpzlyh8dz38fz-libcxx-16.0.6/lib -o rhdf5.so H5.o H5A.o H5D.o H5E.o H5F.o H5G.o H5I.o H5L.o H5O.o H5P.o H5R.o H5S.o H5S_extras.o H5T.o H5T_extras.o H5Z.o H5constants.o HandleList.o HandleListWrap.o bit64conversion.o external_filters.o h5dump.o h5ls.o h5testLock.o h5writeDataFrame.o printdatatype.o utils.o wrap.o -lhdf5 -lhdf5 -L/nix/store/1hfs8ylpsyfrrakhyvskr4dgycd0l16c-R-4.3.2/lib/R/lib -lR -lintl -Wl,-framework -Wl,CoreFoundation
installing to /nix/store/5q2cqvk4ixvpbj9wkni9z1w6l5vk0h9d-r-rhdf5-2.46.1/library/00LOCK-rhdf5/00new/rhdf5/libs
** R
** inst
** byte-compile and prepare package for lazy loading
During startup - Warning messages:
1: Setting LC_CTYPE failed, using "C" 
2: Setting LC_TIME failed, using "C" 
3: Setting LC_MESSAGES failed, using "C" 
4: Setting LC_MONETARY failed, using "C" 
** help
*** installing help indices
*** copying figures
** building package indices
During startup - Warning messages:
1: Setting LC_CTYPE failed, using "C" 
2: Setting LC_TIME failed, using "C" 
3: Setting LC_MESSAGES failed, using "C" 
4: Setting LC_MONETARY failed, using "C" 
** installing vignettes
** testing if installed package can be loaded from temporary location
During startup - Warning messages:
1: Setting LC_CTYPE failed, using "C" 
2: Setting LC_TIME failed, using "C" 
3: Setting LC_MESSAGES failed, using "C" 
4: Setting LC_MONETARY failed, using "C" 
** checking absolute paths in shared objects and dynamic libraries
** testing if installed package can be loaded from final location
During startup - Warning messages:
1: Setting LC_CTYPE failed, using "C" 
2: Setting LC_TIME failed, using "C" 
3: Setting LC_MESSAGES failed, using "C" 
4: Setting LC_MONETARY failed, using "C" 
** testing if installed package keeps a record of temporary installation path
* DONE (rhdf5)
Running phase: fixupPhase
checking for references to /private/tmp/nix-build-r-rhdf5-2.46.1.drv-0/ in /nix/store/5q2cqvk4ixvpbj9wkni9z1w6l5vk0h9d-r-rhdf5-2.46.1...
patching script interpreter paths in /nix/store/5q2cqvk4ixvpbj9wkni9z1w6l5vk0h9d-r-rhdf5-2.46.1
rewriting symlink /nix/store/5q2cqvk4ixvpbj9wkni9z1w6l5vk0h9d-r-rhdf5-2.46.1/nix-support/propagated-user-env-packages to be relative to /nix/store/5q2cqvk4ixvpbj9wkni9z1w6l5vk0h9d-r-rhdf5-2.46.1
/nix/store/5q2cqvk4ixvpbj9wkni9z1w6l5vk0h9d-r-rhdf5-2.46.1
```

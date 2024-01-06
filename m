From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folly: split outputs to reduce closure sizes w/ cmake fixup
Date: Sat, 06 Jan 2024 04:35:50 +0000
Message-ID: <278643.c1879545778@nixpkgs.nixlore.dev>
In-Reply-To: <278643@nixpkgs.nixlore.dev>
References: <278643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278643#issuecomment-1879545778
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Checked:** watchman [builds fine](https://github.com/bryango/nix-build-action/actions/runs/7430234983/job/20219693688) [on top of staging](https://github.com/bryango/nix-build-action/blob/24ec4f31984def5c797c620ee5c39e6a453cfd6a/build-pkg.sh)!

Here are some outdated confusion about possible broken builds...
I found out that darwin watchman [already fails](https://github.com/bryango/nix-build-action/actions/runs/7428489341/job/20215895313) on `HEAD^` (https://github.com/NixOS/nixpkgs/commit/10b0f19e0d6d4998e4e8e6bea70664ae8923d7cf). Namely, it was already failing on the parent of this PR, so this is unrelated to the changes made here (not my fault, yay haha). I will see what I can do to fix it (probably not much, I don't have a mac, but I will try to abuse my github actions).

Some [logs](https://github.com/bryango/nix-build-action/actions/runs/7428489341/job/20215895313) from building on `HEAD^`:
```console
watchman> Running phase: buildPhase
watchman> build flags: -j4 SHELL=/nix/store/5dbzggaw2194zb986zg9yzyjl14kxjra-bash-5.2-p21/bin/bash
watchman> [  0%] Building CXX object CMakeFiles/err.dir/watchman/Poison.cpp.o
watchman> [  1%] Building pywatchman
watchman> [  2%] Building CXX object CMakeFiles/log.dir/watchman/PubSub.cpp.o
watchman> [  3%] Building C object CMakeFiles/wildmatch.dir/watchman/thirdparty/wildmatch/wildmatch.c.o
watchman> Traceback (most recent call last):
watchman>   File "/tmp/nix-build-watchman-2023.08.14.00.drv-0/source/watchman/python/setup.py", line 12, in <module>
watchman>     from setuptools import Extension, setup
watchman> ModuleNotFoundError: No module named 'setuptools'
watchman> During handling of the above exception, another exception occurred:
watchman> Traceback (most recent call last):
watchman>   File "/tmp/nix-build-watchman-2023.08.14.00.drv-0/source/watchman/python/setup.py", line 14, in <module>
watchman>     from distutils.core import Extension, setup
watchman> ModuleNotFoundError: No module named 'distutils'
watchman> make[2]: *** [CMakeFiles/pybuild.dir/build.make:79: build/pytimestamp] Error 1
watchman> make[1]: *** [CMakeFiles/Makefile2:216: CMakeFiles/pybuild.dir/all] Error 2
watchman> make[1]: *** Waiting for unfinished jobs....
watchman> [  3%] Building CXX object CMakeFiles/log.dir/watchman/LogConfig.cpp.o
watchman> [  3%] Linking C static library libwildmatch.a
watchman> [  3%] Built target wildmatch
watchman> [  4%] Building CXX object CMakeFiles/log.dir/watchman/Logging.cpp.o
watchman> [  4%] Building CXX object CMakeFiles/log.dir/watchman/portability/Backtrace.cpp.o
watchman> [  5%] Building CXX object CMakeFiles/err.dir/watchman/root/warnerr.cpp.o
watchman> [  6%] Linking CXX static library liblog.a
watchman> /nix/store/ybd6k83z67yjz427d4qji5i7dycr7azi-clang-wrapper-16.0.6/bin/ranlib: file: liblog.a(Backtrace.cpp.o) has no symbols
watchman> [  6%] Built target log
watchman> [  6%] Linking CXX static library liberr.a
watchman> [  6%] Built target err
watchman> make: *** [Makefile:146: all] Error 2
```
**Update:** watchman [builds fine](https://hydra.nixos.org/build/245492819) on 4a887669bd93a80b40111cd337745d33be35e046, so something in:
- https://github.com/NixOS/nixpkgs/compare/4a887669bd93a80b40111cd337745d33be35e046..10b0f19e0d6d4998e4e8e6bea70664ae8923d7cf

broke watchman on darwin, but it is possible that it has already been fixed in `master` or `staging-next`. Trying to build on the latest staging (probably not gonna work, 300+ derivations).

**Update:** ok, it seems that python is invoked without the needed `setuptools` and `distutils`. Somehow, python sneaks into the build env ([trying to reproduce this](https://github.com/bryango/nix-build-action/actions/runs/7430234983/job/20219693688)); it is not supposed to be there! In [the last successful build](https://hydra.nixos.org/build/245492819/log) 4a887669bd93a80b40111cd337745d33be35e046, there is no python in path ([reproduced here](https://github.com/bryango/nix-build-action/actions/runs/7430352539/job/20219939984)).

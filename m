From: "chernoffa" <chernoffa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: `pkgsCross.raspberryPi.zeroc-ice` on master
Date: Sun, 22 Dec 2024 04:22:48 +0000
Message-ID: <367286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367286
X-GitHub-Login: chernoffa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build `pkgsCross.raspberryPi.zeroc-ice`

## Build log
```sh
/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash: line 1: bin/slice2cpp: cannot execute binary file: Exec format error
make[1]: *** [Makefile:26: src/Ice/generated/Communicator.cpp] Error 126
```
Build Log
```
% nix-build . --no-out-link -A pkgsCross.raspberryPi.zeroc-ice
this derivation will be built:
  /nix/store/l526svh972lppqsxaqxvdqz7x516b2ll-zeroc-ice-armv6l-unknown-linux-gnueabihf-3.7.10.drv
building '/nix/store/l526svh972lppqsxaqxvdqz7x516b2ll-zeroc-ice-armv6l-unknown-linux-gnueabihf-3.7.10.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/vf1bm9y1xld3knjk01wisq777fh7fcjc-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
build flags: -j16 SHELL=/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash prefix=/nix/store/5pczbrz49zgcfbb7ma6z586yhs4wshh7-zeroc-ice-armv6l-unknown-linux-gnueabihf-3.7.10 OPTIMIZE=yes USR_DIR_INSTALL=yes LANGUAGES=cpp CONFIGS=shared SKIP=slice2py
making all in cpp
make[1]: Entering directory '/build/source/cpp'
Compiling [x86_64-static] src/Slice/Grammar.cpp
Compiling [x86_64-static] src/Slice/Scanner.cpp
Compiling [x86_64-static] src/Slice/CPlusPlusUtil.cpp
Compiling [x86_64-static] src/Slice/Checksum.cpp
Compiling [x86_64-static] src/Slice/FileTracker.cpp
Compiling [x86_64-static] src/Slice/JavaUtil.cpp
Compiling [x86_64-static] src/Slice/MD5.cpp
Compiling [x86_64-static] src/Slice/MD5I.cpp
Compiling [x86_64-static] src/Slice/PHPUtil.cpp
Compiling [x86_64-static] src/Slice/Parser.cpp
Compiling [x86_64-static] src/Slice/Preprocessor.cpp
Compiling [x86_64-static] src/Slice/Python.cpp
Compiling [x86_64-static] src/Slice/PythonUtil.cpp
Compiling [x86_64-static] src/Slice/Ruby.cpp
Compiling [x86_64-static] src/Slice/RubyUtil.cpp
Compiling [x86_64-static] src/Slice/SliceUtil.cpp
Compiling [x86_64-static] src/Slice/StringLiteralUtil.cpp
Compiling [x86_64-static] src/IceUtil/ConsoleUtil.cpp
Compiling [x86_64-static] src/IceUtil/ConvertUTF.cpp
Compiling [x86_64-static] src/IceUtil/CtrlCHandler.cpp
Compiling [x86_64-static] src/IceUtil/FileUtil.cpp
Compiling [x86_64-static] src/IceUtil/InputUtil.cpp
Compiling [x86_64-static] src/IceUtil/MutexProtocol.cpp
Compiling [x86_64-static] src/IceUtil/Options.cpp
Compiling [x86_64-static] src/IceUtil/OutputUtil.cpp
Compiling [x86_64-static] src/IceUtil/Random.cpp
Compiling [x86_64-static] src/IceUtil/RecMutex.cpp
Compiling [x86_64-static] src/IceUtil/Shared.cpp
Compiling [x86_64-static] src/IceUtil/StringConverter.cpp
Compiling [x86_64-static] src/IceUtil/StringUtil.cpp
Compiling [x86_64-static] src/IceUtil/ThreadException.cpp
Compiling [x86_64-static] src/IceUtil/Time.cpp
Compiling [x86_64-static] src/IceUtil/UUID.cpp
Compiling [x86_64-static] src/IceUtil/Unicode.cpp
Compiling [x86_64-static] src/IceUtil/UtilException.cpp
Linking [x86_64-static] lib64/libIceUtil.a
Linking [x86_64-static] lib64/libSlice.a
Compiling [x86_64-static] src/slice2confluence/ConfluenceOutput.cpp
Compiling [x86_64-static] src/slice2confluence/Gen.cpp
Compiling [x86_64-static] src/slice2confluence/Main.cpp
Linking [x86_64-static] bin/slice2confluence
Compiling [x86_64-static] src/slice2cpp/Gen.cpp
Compiling [x86_64-static] src/slice2cpp/Main.cpp
Linking [x86_64-static] bin/slice2cpp
Compiling [x86_64-static] src/slice2cs/CsUtil.cpp
Compiling [x86_64-static] src/slice2cs/DotNetNames.cpp
Compiling [x86_64-static] src/slice2cs/Gen.cpp
Compiling [x86_64-static] src/slice2cs/Main.cpp
Linking [x86_64-static] bin/slice2cs
Compiling [x86_64-static] src/slice2html/Gen.cpp
Compiling [x86_64-static] src/slice2html/Main.cpp
Linking [x86_64-static] bin/slice2html
Compiling [x86_64-static] src/slice2java/Gen.cpp
Compiling [x86_64-static] src/slice2java/GenCompat.cpp
Compiling [x86_64-static] src/slice2java/Main.cpp
Linking [x86_64-static] bin/slice2java
Compiling [x86_64-static] src/slice2js/Gen.cpp
Compiling [x86_64-static] src/slice2js/JsUtil.cpp
Compiling [x86_64-static] src/slice2js/Main.cpp
Linking [x86_64-static] bin/slice2js
Compiling [x86_64-static] src/slice2matlab/Main.cpp
Linking [x86_64-static] bin/slice2matlab
Compiling [x86_64-static] src/slice2objc/Gen.cpp
Compiling [x86_64-static] src/slice2objc/Main.cpp
Compiling [x86_64-static] src/slice2objc/ObjCUtil.cpp
Linking [x86_64-static] bin/slice2objc
Compiling [x86_64-static] src/slice2php/Main.cpp
Linking [x86_64-static] bin/slice2php
Compiling [x86_64-static] src/slice2rb/Main.cpp
Linking [x86_64-static] bin/slice2rb
Compiling [x86_64-static] src/slice2swift/Gen.cpp
Compiling [x86_64-static] src/slice2swift/Main.cpp
Compiling [x86_64-static] src/slice2swift/SwiftUtil.cpp
Linking [x86_64-static] bin/slice2swift
Compiling ../slice/Ice/BuiltinSequences.ice
Compiling ../slice/Ice/Communicator.ice
Compiling ../slice/Ice/CommunicatorF.ice
Compiling ../slice/Ice/Connection.ice
Compiling ../slice/Ice/ConnectionF.ice
Compiling ../slice/Ice/Current.ice
/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash: line 1: bin/slice2cpp: cannot execute binary file: Exec format error
Compiling ../slice/Ice/Endpoint.ice
Compiling ../slice/Ice/EndpointF.ice
/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash: line 1: bin/slice2cpp: cannot execute binary file: Exec format error
Compiling ../slice/Ice/EndpointTypes.ice
/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash: line 1: bin/slice2cpp: cannot execute binary file: Exec format error
Compiling ../slice/Ice/FacetMap.ice
/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash: line 1: bin/slice2cpp: cannot execute binary file: Exec format error
Compiling ../slice/Ice/Identity.ice
Compiling ../slice/Ice/ImplicitContext.ice
/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash: line 1: bin/slice2cpp: cannot execute binary file: Exec format error
Compiling ../slice/Ice/ImplicitContextF.ice
/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash: line 1: bin/slice2cpp: cannot execute binary file: Exec format error
/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash: line 1: bin/slice2cpp: cannot execute binary file: Exec format error
make[1]: *** [Makefile:28: src/Ice/generated/BuiltinSequences.cpp] Error 126
make[1]: *** Waiting for unfinished jobs....
Compiling ../slice/Ice/Instrumentation.ice
/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash: line 1: bin/slice2cpp: cannot execute binary file: Exec format error
make[1]: *** [Makefile:26: src/Ice/generated/Communicator.cpp] Error 126
/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash: line 1: bin/slice2cpp: cannot execute binary file: Exec format error
/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash: line 1: bin/slice2cpp: cannot execute binary file: Exec format error
/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash: line 1: bin/slice2cpp: cannot execute binary file: Exec format error
make[1]: *** [Makefile:28: src/Ice/generated/CommunicatorF.cpp] Error 126
/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash: line 1: bin/slice2cpp: cannot execute binary file: Exec format error
/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash: line 1: bin/slice2cpp: cannot execute binary file: Exec format error
make[1]: *** [Makefile:28: src/Ice/generated/Connection.cpp] Error 126
/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash: line 1: bin/slice2cpp: cannot execute binary file: Exec format error
/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash: line 1: bin/slice2cpp: cannot execute binary file: Exec format error
/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash: line 1: bin/slice2cpp: cannot execute binary file: Exec format error
/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash: line 1: bin/slice2cpp: cannot execute binary file: Exec format error
make[1]: *** [Makefile:28: src/Ice/generated/ConnectionF.cpp] Error 126
make[1]: *** [Makefile:28: src/Ice/generated/Current.cpp] Error 126
/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash: line 1: bin/slice2cpp: cannot execute binary file: Exec format error
/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash: line 1: bin/slice2cpp: cannot execute binary file: Exec format error
/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash: line 1: bin/slice2cpp: cannot execute binary file: Exec format error
/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash: line 1: bin/slice2cpp: cannot execute binary file: Exec format error
make[1]: *** [Makefile:28: src/Ice/generated/Endpoint.cpp] Error 126
/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash: line 1: bin/slice2cpp: cannot execute binary file: Exec format error
/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash: line 1: bin/slice2cpp: cannot execute binary file: Exec format error
make[1]: *** [Makefile:28: src/Ice/generated/EndpointTypes.cpp] Error 126
make[1]: *** [Makefile:28: src/Ice/generated/EndpointF.cpp] Error 126
/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash: line 1: bin/slice2cpp: cannot execute binary file: Exec format error
make[1]: *** [Makefile:28: src/Ice/generated/FacetMap.cpp] Error 126
/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash: line 1: bin/slice2cpp: cannot execute binary file: Exec format error
make[1]: *** [Makefile:28: src/Ice/generated/Identity.cpp] Error 126
/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash: line 1: bin/slice2cpp: cannot execute binary file: Exec format error
make[1]: *** [Makefile:28: src/Ice/generated/ImplicitContext.cpp] Error 126
/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash: line 1: bin/slice2cpp: cannot execute binary file: Exec format error
make[1]: *** [Makefile:28: src/Ice/generated/Instrumentation.cpp] Error 126
/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash: line 1: bin/slice2cpp: cannot execute binary file: Exec format error
make[1]: *** [Makefile:28: src/Ice/generated/ImplicitContextF.cpp] Error 126
make[1]: Leaving directory '/build/source/cpp'
make: *** [Makefile:20: all] Error 1
```## Additional context

It seems like the derivation tries to use a binary built for the target platform during the build.

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.167.4-microsoft-standard-WSL2, NixOS, 25.05 (Warbler), 25.05.20241207.22c3f2c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixos-23.11"`
 - channels(nixos): `"home-manager, nixpkgs"`
 - nixpkgs: `/nix/store/avxvalb7xf8x4avmrbcvn1vr5yy46kxs-source`

## Notify maintainers

@abbradar

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/367286

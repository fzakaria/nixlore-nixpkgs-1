From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mongodb-ce: init at 7.0.12
Date: Fri, 23 Aug 2024 08:47:33 +0000
Message-ID: <333623.c2306610256@nixpkgs.nixlore.dev>
In-Reply-To: <333623@nixpkgs.nixlore.dev>
References: <333623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333623#issuecomment-2306610256
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's failing on `x86_64-darwin`:
```
install: skipping file '/dev/fd/63', as it was replaced while being copied
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
install: skipping file '/dev/fd/63', as it was replaced while being copied
unpacking source archive /nix/store/27msp8r5kmcqx78zmvx18jyhg331f9di-mongodb-macos-x86_64-7.0.12.tgz
source root is mongodb-macos-x86_64-7.0.12
setting SOURCE_DATE_EPOCH to timestamp 1719341791 of file mongodb-macos-x86_64-7.0.12/bin/mongos
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
install: skipping file '/dev/fd/63', as it was replaced while being copied
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
install: skipping file '/dev/fd/63', as it was replaced while being copied
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
install: skipping file '/dev/fd/63', as it was replaced while being copied
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
install: skipping file '/dev/fd/63', as it was replaced while being copied
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
install: skipping file '/dev/fd/63', as it was replaced while being copied
checking for references to /private/tmp/nix-build-mongodb-ce-7.0.12.drv-0/ in /nix/store/m0dvrwgr5zwpxw4s5mq8p8vsrpp0z5iz-mongodb-ce-7.0.12...
patching script interpreter paths in /nix/store/m0dvrwgr5zwpxw4s5mq8p8vsrpp0z5iz-mongodb-ce-7.0.12
stripping (with command strip and flags -S) in  /nix/store/m0dvrwgr5zwpxw4s5mq8p8vsrpp0z5iz-mongodb-ce-7.0.12/bin
PLEASE submit a bug report to https://github.com/llvm/llvm-project/issues/ and include the crash backtrace.
Stack dump:
0.      Program arguments: /nix/store/xwa9wwj8yjk0mk5xnxbkrp2a37vn4i0w-cctools-binutils-darwin-1010.6/bin/strip --enable-deterministic-archives -S /nix/store/m0dvrwgr5zwpxw4s5mq8p8vsrpp0z5iz-mongodb-ce-7.0.12/bin/mongos
Stack dump without symbol names (ensure you have llvm-symbolizer in your PATH or set the environment var `LLVM_SYMBOLIZER_PATH` to point to it):
0  libLLVM.dylib            0x000000010f7d26cc llvm::sys::PrintStackTrace(llvm::raw_ostream&, int) + 60
1  libLLVM.dylib            0x000000010f7d1518 llvm::sys::RunSignalHandlers() + 264
2  libLLVM.dylib            0x000000010f7d2dc9 SignalHandler(int) + 361
3  libsystem_platform.dylib 0x00007ff8054ccfdd _sigtramp + 29
4  libcorecrypto.dylib      0x00007ff80521563e cbc_wrapper_aesni + 38
5  libLLVM.dylib            0x000000011112a592 llvm::objcopy::macho::MachOWriter::writeTail() + 1506
6  libLLVM.dylib            0x000000011112a988 llvm::objcopy::macho::MachOWriter::write() + 248
7  libLLVM.dylib            0x000000011111ed4a llvm::objcopy::macho::executeObjcopyOnBinary(llvm::objcopy::CommonConfig const&, llvm::objcopy::MachOConfig const&, llvm::object::MachOObjectFile&, llvm::raw_ostream&) + 11642
8  libLLVM.dylib            0x00000001110d9689 llvm::objcopy::executeObjcopyOnBinary(llvm::objcopy::MultiFormatConfig const&, llvm::object::Binary&, llvm::raw_ostream&) + 249
9  llvm-objcopy             0x000000010769174f std::__1::__function::__func<executeObjcopy(llvm::objcopy::ConfigManager&)::$_2, std::__1::allocator<executeObjcopy(llvm::objcopy::ConfigManager&)::$_2>, llvm::Error (llvm::raw_ostream&)>::operator()(llvm::ra>
10 libLLVM.dylib            0x000000010f7b6f0d llvm::writeToOutput(llvm::StringRef, std::__1::function<llvm::Error (llvm::raw_ostream&)>) + 285
11 llvm-objcopy             0x00000001076902f7 llvm_objcopy_main(int, char**) + 2583
12 dyld                     0x00007ff805112345 start + 1909
xargs: strip: terminated by signal 11
PLEASE submit a bug report to https://github.com/llvm/llvm-project/issues/ and include the crash backtrace.
Stack dump:
0.      Program arguments: /nix/store/xwa9wwj8yjk0mk5xnxbkrp2a37vn4i0w-cctools-binutils-darwin-1010.6/bin/strip --enable-deterministic-archives -S /nix/store/m0dvrwgr5zwpxw4s5mq8p8vsrpp0z5iz-mongodb-ce-7.0.12/bin/mongod
Stack dump without symbol names (ensure you have llvm-symbolizer in your PATH or set the environment var `LLVM_SYMBOLIZER_PATH` to point to it):
0  libLLVM.dylib            0x00000001097d26cc llvm::sys::PrintStackTrace(llvm::raw_ostream&, int) + 60
1  libLLVM.dylib            0x00000001097d1518 llvm::sys::RunSignalHandlers() + 264
2  libLLVM.dylib            0x00000001097d2dc9 SignalHandler(int) + 361
3  libsystem_platform.dylib 0x00007ff8054ccfdd _sigtramp + 29
4  libcorecrypto.dylib      0x00007ff80521563e cbc_wrapper_aesni + 38
5  libLLVM.dylib            0x000000010b12a592 llvm::objcopy::macho::MachOWriter::writeTail() + 1506
6  libLLVM.dylib            0x000000010b12a988 llvm::objcopy::macho::MachOWriter::write() + 248
7  libLLVM.dylib            0x000000010b11ed4a llvm::objcopy::macho::executeObjcopyOnBinary(llvm::objcopy::CommonConfig const&, llvm::objcopy::MachOConfig const&, llvm::object::MachOObjectFile&, llvm::raw_ostream&) + 11642
8  libLLVM.dylib            0x000000010b0d9689 llvm::objcopy::executeObjcopyOnBinary(llvm::objcopy::MultiFormatConfig const&, llvm::object::Binary&, llvm::raw_ostream&) + 249
9  llvm-objcopy             0x000000010167774f std::__1::__function::__func<executeObjcopy(llvm::objcopy::ConfigManager&)::$_2, std::__1::allocator<executeObjcopy(llvm::objcopy::ConfigManager&)::$_2>, llvm::Error (llvm::raw_ostream&)>::operator()(llvm::ra>
10 libLLVM.dylib            0x00000001097b6f0d llvm::writeToOutput(llvm::StringRef, std::__1::function<llvm::Error (llvm::raw_ostream&)>) + 285
11 llvm-objcopy             0x00000001016762f7 llvm_objcopy_main(int, char**) + 2583
12 dyld                     0x00007ff805112345 start + 1909
xargs: strip: terminated by signal 11
```
Perhaps @Nixos/darwin-maintainers might help?

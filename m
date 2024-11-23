From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emscripten: 3.1.64 -> 3.1.73
Date: Sat, 23 Nov 2024 21:22:19 +0000
Message-ID: <343743.c2495658327@nixpkgs.nixlore.dev>
In-Reply-To: <343743@nixpkgs.nixlore.dev>
References: <343743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343743#issuecomment-2495658327
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Log of binaryen build failure.

[binaryen.log](https://github.com/user-attachments/files/17882589/binaryen.log)

```
[ 97%] [32m[1mLinking CXX executable ../../bin/binaryen-unittests[0m
/nix/store/va7kw1i822h95im4jacci19v0cqajfyf-binutils-2.43.1/bin/ld: CMakeFiles/binaryen-unittests.dir/binary-reader.cpp.o: in function `_GLOBAL__sub_I_binary_reader.cpp':
binary-reader.cpp:(.text.startup+0x152): undefined reference to `testing::internal::MakeAndRegisterTestInfo(char const*, char const*, char const*, char const*, testing::internal::CodeLocation, void const*, void (*)(), void (*)(), testing::internal::TestFactoryBase*)'
/nix/store/va7kw1i822h95im4jacci19v0cqajfyf-binutils-2.43.1/bin/ld: CMakeFiles/binaryen-unittests.dir/cfg.cpp.o: in function `__static_initialization_and_destruction_0()':
cfg.cpp:(.text.startup+0x25e): undefined reference to `testing::internal::MakeAndRegisterTestInfo(char const*, char const*, char const*, char const*, testing::internal::CodeLocation, void const*, void (*)(), void (*)(), testing::internal::TestFactoryBase*)'
/nix/store/va7kw1i822h95im4jacci19v0cqajfyf-binutils-2.43.1/bin/ld: cfg.cpp:(.text.startup+0x31b): undefined reference to `testing::internal::MakeAndRegisterTestInfo(char const*, char const*, char const*, char const*, testing::internal::CodeLocation, void const*, void (*)(), void (*)(), testing::internal::TestFactoryBase*)'
/nix/store/va7kw1i822h95im4jacci19v0cqajfyf-binutils-2.43.1/bin/ld: cfg.cpp:(.text.startup+0x3d8): undefined reference to `testing::internal::MakeAndRegisterTestInfo(char const*, char const*, char const*, char const*, testing::internal::CodeLocation, void const*, void (*)(), void (*)(), testing::internal::TestFactoryBase*)'
/nix/store/va7kw1i822h95im4jacci19v0cqajfyf-binutils-2.43.1/bin/ld: cfg.cpp:(.text.startup+0x495): undefined reference to `testing::internal::MakeAndRegisterTestInfo(char const*, char const*, char const*, char const*, testing::internal::CodeLocation, void const*, void (*)(), void (*)(), testing::internal::TestFactoryBase*)'
/nix/store/va7kw1i822h95im4jacci19v0cqajfyf-binutils-2.43.1/bin/ld: CMakeFiles/binaryen-unittests.dir/cfg.cpp.o:cfg.cpp:(.text.startup+0x552): more undefined references to `testing::internal::MakeAndRegisterTestInfo(char const*, char const*, char const*, char const*, testing::internal::CodeLocation, void const*, void (*)(), void (*)(), testing::internal::TestFactoryBase*)' follow
collect2: error: ld returned 1 exit status
make[2]: *** [test/gtest/CMakeFiles/binaryen-unittests.dir/build.make:322: bin/binaryen-unittests] Error 1
make[1]: *** [CMakeFiles/Makefile2:1003: test/gtest/CMakeFiles/binaryen-unittests.dir/all] Error 2
```

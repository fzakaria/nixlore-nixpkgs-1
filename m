From: "concatime" <concatime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.arm-embedded.clangStdenv
Date: Sun, 13 Apr 2025 19:27:51 +0000
Message-ID: <395349.c2800088957@nixpkgs.nixlore.dev>
In-Reply-To: <395349@nixpkgs.nixlore.dev>
References: <395349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395349#issuecomment-2800088957
X-GitHub-Login: concatime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, looking at [this test](https://github.com/llvm/llvm-project/blob/release/19.x/compiler-rt/cmake/base-config-ix.cmake#L272), it seems that this behavior is expected from the LLVM team.
```cmake
        test_target_arch(arm "" "-march=armv7-a" "-mfloat-abi=soft")
```

From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.tblgen: add missing lldb-tblgen
Date: Sun, 26 Jan 2025 23:37:42 +0000
Message-ID: <375654.c2614635653@nixpkgs.nixlore.dev>
In-Reply-To: <375654@nixpkgs.nixlore.dev>
References: <375654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375654#issuecomment-2614635653
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this broke the Darwin `stdenv`:

```
CMake Error at /tmp/nix-build-llvm-tblgen-19.1.7.drv-0/llvm-tblgen-src-19.1.7/lldb/test/CMakeLists.txt:197 (message):
  LLDB test suite requires libc++, but it is currently disabled.  Please add
  `libcxx` to `LLVM_ENABLE_RUNTIMES` or disable tests via
  `LLDB_INCLUDE_TESTS=OFF`.
```

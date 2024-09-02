From: "dxwil" <dxwil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] box64: add option for apple silicon
Date: Mon, 02 Sep 2024 16:34:45 +0000
Message-ID: <337672.c2325080837@nixpkgs.nixlore.dev>
In-Reply-To: <337672@nixpkgs.nixlore.dev>
References: <337672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337672#issuecomment-2325080837
X-GitHub-Login: dxwil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, v0.3.0 doesn't pass a test for me, if I build the same version manually with `cmake .. -D M1=1 -D ARM_DYNAREC=1 -D ARM64=1` it works. But if I build with
```
environment.systemPackages = with pkgs; [
  # Optimised for my hardware
  (unstable.box64.overrideAttrs (oldAttrs: {
    cmakeFlags = oldAttrs.cmakeFlags ++ [
      (lib.cmakeBool "M1" true)
    ];
  }))
];
```
it fails with
```
29/30 Test #29: avx_intrinsics ...................***Failed    0.04 sec
CMake Error at /build/source/runTest.cmake:55 (message):
  Failed: The output of /build/source/build/box64 did not match
  /build/source/tests/ref30.txt



30/30 Test #26: sse4_2 ...........................   Passed    0.58 sec

97% tests passed, 1 tests failed out of 30

Total Test time (real) =   0.67 sec

The following tests FAILED:
         29 - avx_intrinsics (Failed)
Errors while running CTest
make: *** [Makefile:91: test] Error 8
```

But if I build the stable version from nixpkgs, then it works

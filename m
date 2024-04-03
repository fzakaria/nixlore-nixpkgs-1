From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] qt6: 6.6.3 -> 6.7.0
Date: Wed, 03 Apr 2024 17:07:00 +0000
Message-ID: <300933.c2035134474@nixpkgs.nixlore.dev>
In-Reply-To: <300933@nixpkgs.nixlore.dev>
References: <300933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300933#issuecomment-2035134474
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The aligned allocation failure is because clang is hardcoded to fail with aligned allocations if the deployment target is older than 10.13 because that’s the first release when Apple shipped support in the OS’s libc++.

https://github.com/llvm/llvm-project/blob/5b702be1e80b8733786ac48ceaf04f2936616d1b/clang/include/clang/Basic/AlignedAllocation.h#L24_L41

However, libc++ can implement aligned allocations using `posix_memalign`, which is available since 10.6 IIRC. In fact, C99 `aligned_alloc` is not available until 10.15, so 10.13 and 10.14 had to use that implementation.

The error van be worked around by setting the deployment target to 10.13, but since the minimum version supported by Qt is 11.0, it’s better to use that. The easiest way is using `overrideSDK`.

https://github.com/NixOS/nixpkgs/blob/fd281bd6b7d3e32ddfa399853946f782553163b5/pkgs/top-level/all-packages.nix#L24217

Change that line to following (modulo typos sunce I’m replying on my phone).

```nix
    stdenv =
      if stdenv.isDarwin then
        overrideSDK stdenv {
          darwinMinVersion = "11.0";
          darwinSdkVersion = "11.0";
        }
      else
        stdenv;
```

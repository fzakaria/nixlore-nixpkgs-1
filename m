From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ed: 1.20.1 -> 1.20.2
Date: Sat, 27 Apr 2024 20:31:54 +0000
Message-ID: <306638.c2081174330@nixpkgs.nixlore.dev>
In-Reply-To: <306638@nixpkgs.nixlore.dev>
References: <306638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306638#issuecomment-2081174330
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://github.com/NixOS/nixpkgs/pull/306638/checks?check_run_id=24247573100

This looks more like a dependency failure than `ed` itself:

```
[2331/4188] Building CXX object lib/Target/PowerPC/CMakeFiles/LLVMPowerPCCodeGen.dir/PPCVSXFMAMutate.cpp.o
error: building of '/nix/store/lcwnd02q3xl7rpiji5xwchk4r6imlcyy-llvm-16.0.6.drv^out' from .drv file timed out after 3600 seconds
```

Ofborg has a 1-hour timeout for derivations. `llvm` happens to be a heavyweight one that does not always fit into the slot.

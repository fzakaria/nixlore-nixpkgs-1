From: "trzpiot" <trzpiot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prusa-slicer: fix build on darwin
Date: Thu, 25 Jan 2024 16:15:03 +0000
Message-ID: <283675.c1910531425@nixpkgs.nixlore.dev>
In-Reply-To: <283675@nixpkgs.nixlore.dev>
References: <283675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283675#issuecomment-1910531425
X-GitHub-Login: trzpiot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for fixing it for aarch64-darwin! 🙂 Tried to export a project in PrusaSlicer, looks good.

I also tried to build it for x86_64-darwin, but it failed. What's the best approach? Setting the broken attribute for x86_64-darwin? Unfortunately I am not familiar with the C++ stack to try to fix it. 😄

Result of `nixpkgs-review pr 283675` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- prusa-slicer
```
error: builder for '/nix/store/3hgc19jvd7mdkk69ma1zz2mhvrxm74jz-openvdb-11.0.0.drv' failed with exit code 2;
       last 10 log lines:
       >     : mTree(EdgeData())
       >       ^
       > /nix/store/jm4lf5x69l3hqfnsxrb6xp1n30pz8vlk-tbb-2021.8.0-dev/include/tbb/../oneapi/tbb/parallel_for.h:66:8: note: if you supply your own aligned allocation functions, use -faligned-allocation to silence this diagnostic
       > struct start_for : public task {
       >        ^
       > fatal error: too many errors emitted, stopping now [-ferror-limit=]
       > 20 errors generated.
       > make[2]: *** [openvdb/openvdb/CMakeFiles/openvdb_shared.dir/build.make:76: openvdb/openvdb/CMakeFiles/openvdb_shared.dir/instantiations/VolumeToSpheres.cc.o] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:158: openvdb/openvdb/CMakeFiles/openvdb_shared.dir/all] Error 2
       > make: *** [Makefile:146: all] Error 2

From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] littlegptracker: 0-unstable-2020-11-26 -> 1.4.2
Date: Sat, 23 Nov 2024 21:43:31 +0000
Message-ID: <352617.c2495663097@nixpkgs.nixlore.dev>
In-Reply-To: <352617@nixpkgs.nixlore.dev>
References: <352617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352617#issuecomment-2495663097
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin evals now, but does not build:

```
c++ -MMD -MF /private/tmp/nix-build-littlegptracker-1.4.2.drv-0/source/projects/buildOSX/Logger.d -O3 -Wall -DPLATFORM_OSX -I/private/tmp/nix-build-littlegptracker-1.4.2.drv-0/source/projects -I/Library/Frameworks/SDL.framework/Headers  -c /private/tmp/nix-build-littlegptracker-1.4.2.drv-0/source/projects/../sources/System/Console/Logger.cpp -o Logger.o
In file included from /private/tmp/nix-build-littlegptracker-1.4.2.drv-0/source/projects/../sources/System/Console/Logger.cpp:1:
In file included from /private/tmp/nix-build-littlegptracker-1.4.2.drv-0/source/projects/../sources/System/Console/Logger.h:3:
/private/tmp/nix-build-littlegptracker-1.4.2.drv-0/source/projects/../sources/System/Console/Trace.h:5:10: fatal error: 'Foundation/T_Singleton.h' file not found
#include "Foundation/T_Singleton.h"
         ^~~~~~~~~~~~~~~~~~~~~~~~~~
/private/tmp/nix-build-littlegptracker-1.4.2.drv-0/source/projects/../sources/System/Console/Trace.h:5:10: note: did not find header 'T_Singleton.h' in framework 'Foundation' (loaded from '/nix/store/9l0nxr441n8qr0dk5n48m38dz4dswmg5-apple-sdk-10.12.2/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks')
```

Please either fix it or mark darwin as broken

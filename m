From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixVersions.latest: 2.26 -> 2.28
Date: Wed, 09 Apr 2025 06:12:49 +0000
Message-ID: <396773.c2788382423@nixpkgs.nixlore.dev>
In-Reply-To: <396773@nixpkgs.nixlore.dev>
References: <396773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396773#issuecomment-2788382423
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix 2.28 doesn't cross compile:
```
% nix-build . -A pkgsCross.aarch64-multiplatform.nixVersions.latest
<..................>

Executing subproject libmain-c

libmain-c| Project name: nix-main-c
libmain-c| Project version: 2.28.1
libmain-c| C++ compiler for the host machine: aarch64-unknown-linux-gnu-g++ (gcc 14.2.1 "aarch64-unknown-linux-gnu-g++ (GCC) 14.2.1 20241116")
libmain-c| C++ linker for the host machine: aarch64-unknown-linux-gnu-g++ ld.bfd 2.43.1
libmain-c| Compiler for language cpp for the build machine not found.
libmain-c| Dependency nix-util found: YES 2.28.1 (overridden)
libmain-c| Dependency nix-store found: YES 2.28.1 (overridden)
libmain-c| Dependency nix-main found: YES 2.28.1 (overridden)
libmain-c| Dependency nix-util-c found: YES 2.28.1 (overridden)
libmain-c| Dependency nix-store-c found: YES 2.28.1 (overridden)
libmain-c| Dependency threads found: YES unknown (cached)
libmain-c| Build targets in project: 27
libmain-c| Subproject libmain-c finished.


Executing subproject libutil-test-support

libutil-test-support| Project name: nix-util-test-support
libutil-test-support| Project version: 2.28.1
libutil-test-support| C++ compiler for the host machine: aarch64-unknown-linux-gnu-g++ (gcc 14.2.1 "aarch64-unknown-linux-gnu-g++ (GCC) 14.2.1 20241116")
libutil-test-support| C++ linker for the host machine: aarch64-unknown-linux-gnu-g++ ld.bfd 2.43.1
libutil-test-support| Compiler for language cpp for the build machine not found.
libutil-test-support| Dependency nix-util found: YES 2.28.1 (overridden)
libutil-test-support| Dependency nix-util-c found: YES 2.28.1 (overridden)
libutil-test-support| Run-time dependency rapidcheck found: NO (tried pkgconfig and cmake)

src/libutil-test-support/meson.build:25:13: ERROR: Dependency "rapidcheck" not found, tried pkgconfig and cmake

A full log can be found at /build/source/build/meson-logs/meson-log.txt
```

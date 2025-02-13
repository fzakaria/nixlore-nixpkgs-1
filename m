From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bwa-mem2: fix compilation issue
Date: Thu, 13 Feb 2025 23:16:05 +0000
Message-ID: <380725.c2657905102@nixpkgs.nixlore.dev>
In-Reply-To: <380725@nixpkgs.nixlore.dev>
References: <380725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380725#issuecomment-2657905102
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`safestringlib` now builds fine on all platforms.
`bwa-mem2` fails on `x86_64-darwin`:
```
clang++ -g -O3 -fpermissive -msse -msse2 -msse3 -mssse3 -msse4.1   src/main.o libbwa.a -lpthread -lm -lz -L. -lbwa -L/nix/store/qxi18xq5pncpb28n46pgg7xx4isc7ff9-safestringlib-1.2.0->
ld: library not found for -l:libsafestring.a
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [Makefile:107: bwa-mem2] Error 1
```

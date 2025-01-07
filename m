From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gittyup: fix build
Date: Tue, 07 Jan 2025 18:22:32 +0000
Message-ID: <371808.c2575957466@nixpkgs.nixlore.dev>
In-Reply-To: <371808@nixpkgs.nixlore.dev>
References: <371808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371808#issuecomment-2575957466
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build still fails for me: https://paste.fliegendewurst.eu/NSliOd.log

```
FAILED: test/dep/zip/CMakeFiles/zip.dir/src/zip.c.o 
/nix/store/cfncx7a496zhh9f98qdzidq3shzl1an9-gcc-wrapper-14-20241116/bin/gcc -DCURR_YEAR=1980 -DDEBUG_OUTPUT_GENERAL -I/build/source/test/dep/zip/src -Wall -Wextra -Werror -pedantic -O3 -DNDEBUG -fPIC -fvisibility=hidden -MD -MT test/dep/zip/CMakeFiles/zip.dir/src/zip.c.o -MF test/dep/zip/CMakeFiles/zip.dir/src/zip.c.o.d -o test/dep/zip/CMakeFiles/zip.dir/src/zip.c.o -c /build/source/test/dep/zip/src/zip.c
In file included from /build/source/test/dep/zip/src/zip.c:39:
/build/source/test/dep/zip/src/miniz.h:4988:9: note: '#pragma message: Using fopen, ftello, fseeko, stat() etc. path for file I/O - this path may not support large files.'
 4988 | #pragma message(                                                               \
      |         ^~~~~~~
/build/source/test/dep/zip/src/zip.c: In function 'zip_stream_copy':
/build/source/test/dep/zip/src/zip.c:1676:24: error: 'calloc' sizes specified with 'sizeof' in the earlier argument and not in the later argument [-Werror=calloc-transposed-args]
 1676 |   *buf = calloc(sizeof(unsigned char), n);
      |                        ^~~~~~~~
/build/source/test/dep/zip/src/zip.c:1676:24: note: earlier argument should specify number of elements, later size of each element
cc1: all warnings being treated as errors
```

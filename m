From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ffmpeg: building a minimal variant unearths header issue in `libavutil/tests/pixelutils.c`
Date: Sun, 10 Nov 2024 21:41:03 +0000
Message-ID: <355077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355077
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

Building ffmpeg with some minimal set of deps by i.e. setting `withHeadlessDeps = false;` and then selectively enabling a few features, you run into this compilation error:
```
libavutil/tests/pixelutils.c: In function 'run_single_test':
libavutil/tests/pixelutils.c:88:34: error: 'sad_c' undeclared (first use in this function)
   88 |     av_pixelutils_sad_fn f_ref = sad_c[n - 1];
      |                                  ^~~~~
libavutil/tests/pixelutils.c:88:34: note: each undeclared identifier is reported only once for each function it appears in
In file included from ./libavutil/version.h:30,
                 from ./libavutil/log.h:26,
                 from ./libavutil/avassert.h:34,
                 from libavutil/tests/pixelutils.c:21:
libavutil/tests/pixelutils.c: In function 'run_test':
libavutil/tests/pixelutils.c:112:41: error: 'sad_c' undeclared (first use in this function)
  112 |         for (i = 1; i <= FF_ARRAY_ELEMS(sad_c); i++) {
      |                                         ^~~~~
./libavutil/macros.h:53:35: note: in definition of macro 'FF_ARRAY_ELEMS'
   53 | #define FF_ARRAY_ELEMS(a) (sizeof(a) / sizeof((a)[0]))
      |                                   ^
libavutil/tests/pixelutils.c: In function 'main':
libavutil/tests/pixelutils.c:152:5: error: implicit declaration of function 'memset' [-Werror=implicit-function-declaration]
  152 |     memset(buf1, 0xff, W1*H1);
      |     ^~~~~~
libavutil/tests/pixelutils.c:28:1: note: include '<string.h>' or provide a declaration of 'memset'
   27 | #include "libavutil/pixfmt.h"
  +++ |+#include <string.h>
   28 | 
libavutil/tests/pixelutils.c:152:5: warning: incompatible implicit declaration of built-in function 'memset' [-Wbuiltin-declaration-mismatch]
  152 |     memset(buf1, 0xff, W1*H1);
      |     ^~~~~~
libavutil/tests/pixelutils.c:152:5: note: include '<string.h>' or provide a declaration of 'memset'
cc1: some warnings being treated as errors
make: *** [ffbuild/common.mak:82: libavutil/tests/pixelutils.o] Error 1
make: *** Waiting for unfinished jobs....
```
This suggests header issues.

Workaround is to disable checks which is :/

### Additional context
Add any other context about the problem here.

Googling the error messages, I found out that @IonAgorria ran into this before: https://github.com/KD-lab-Open-Source/Perimeter/blob/ec846716f6c639528a635f31e60ebc28cba4d53f/flake.nix#L173

### Notify maintainers

@jopejoe1 @emilazy

### Metadata

343b0a2225308ff6b8f2a1638f8664bc4bc7037b

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/355077

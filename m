From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gst_all_1.gst-plugins-good: restore support for dlopen libsoup on Darwin
Date: Fri, 07 Jun 2024 02:57:44 +0000
Message-ID: <317737.rc1630569660@nixpkgs.nixlore.dev>
In-Reply-To: <317737.patch.f806d30ae28a@nixpkgs.nixlore.dev>
References: <317737@nixpkgs.nixlore.dev> <317737.patch.f806d30ae28a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317737#discussion_r1630569660
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/good/souploader.diff b/pkgs/development/libraries/gstreamer/good/souploader.diff
> @@ -1,13 +1,164 @@
> [...]
> +      * If so use that. Otherwise we will try to load our own version to use preferring 3. */
> + 
> +-    if ((handle = dlopen (LIBSOUP_3_SONAME, RTLD_NOW | RTLD_NOLOAD))) {
> +-      libsoup_sonames[0] = LIBSOUP_3_SONAME;
> +-      GST_DEBUG ("LibSoup 3 found");
> +-    } else if ((handle = dlopen (LIBSOUP_2_SONAME, RTLD_NOW | RTLD_NOLOAD))) {
> +-      libsoup_sonames[0] = LIBSOUP_2_SONAME;
> ++    if ((handle = dlopen ("@nixLibSoup2Path@/" LIBSOUP_2_SONAME, RTLD_NOW | RTLD_NOLOAD))) {

using the full path here will fail for linux when the resolved files differ (hardlinks ok, copies fail) but will succeed when just using the basename.

dlopen tests
```c
#include <dlfcn.h>
#include <stdbool.h>
#include <stdio.h>

#ifdef __APPLE__
#define SO_SUFFIX "dylib"
#define LIBSOUP_2 "libsoup-2.4.1.dylib"
#define LIBSOUP_3 "libsoup-3.0.0.dylib"
#else
#define SO_SUFFIX "so"
#define LIBSOUP_2 "libsoup-2.4.so.1"
#define LIBSOUP_3 "libsoup-3.0.so.0"
#endif

#define LIBSOUP_2_SYMLNK "libsoup-2.4." SO_SUFFIX
#define LIBSOUP_3_SYMLNK "libsoup-3.0." SO_SUFFIX

int main(void)
{
    const char * const libs [] = {
        LIBSOUP_3,
        LIBSOUP_3_SYMLNK,
        LIBSOUP_2,
        LIBSOUP_2_SYMLNK,
        SOUP3_PATH "/" LIBSOUP_3,
        SOUP3_PATH "/" LIBSOUP_3_SYMLNK,
        SOUP2_PATH "/" LIBSOUP_2,
        SOUP2_PATH "/" LIBSOUP_2_SYMLNK,
    };
    for (size_t i = 0; i < sizeof libs / sizeof *libs; i++) {
        bool opened = dlopen(libs[i], RTLD_NOW | RTLD_NOLOAD) != NULL;
        printf(opened ? "opened succeeded: %s\n" :
                        "open failed:      %s\n", libs[i]);
    }
    return 0;
}
```
```console
$ nix-build '<nixpkgs>' -A libsoup_3 -A libsoup
$ $CC -Wall main.c -L$PWD/result-2/lib -Wl,-R$PWD/result-2/lib -lsoup-2.4 -o test -DSOUP3_PATH=\"$PWD/result/lib\" -DSOUP2_PATH=\"$PWD/result-2/lib\"
$ ./test
open failed:      libsoup-3.0.so.0
open failed:      libsoup-3.0.so
opened succeeded: libsoup-2.4.so.1
opened succeeded: libsoup-2.4.so
open failed:      /home/anna/src/dlopen/result/lib/libsoup-3.0.so.0
open failed:      /home/anna/src/dlopen/result/lib/libsoup-3.0.so
opened succeeded: /home/anna/src/dlopen/result-2/lib/libsoup-2.4.so.1
opened succeeded: /home/anna/src/dlopen/result-2/lib/libsoup-2.4.so
$ cp -r result-2/ copy
$ $CC -Wall main.c -L$PWD/result-2/lib -Wl,-R$PWD/result-2/lib -lsoup-2.4 -o test -DSOUP3_PATH=\"$PWD/result/lib\" -DSOUP2_PATH=\"$PWD/copy/lib\" 
$ ./test
open failed:      libsoup-3.0.so.0
open failed:      libsoup-3.0.so
opened succeeded: libsoup-2.4.so.1
opened succeeded: libsoup-2.4.so
open failed:      /home/anna/src/dlopen/result/lib/libsoup-3.0.so.0
open failed:      /home/anna/src/dlopen/result/lib/libsoup-3.0.so
open failed:      /home/anna/src/dlopen/copy/lib/libsoup-2.4.so.1
open failed:      /home/anna/src/dlopen/copy/lib/libsoup-2.4.so
```

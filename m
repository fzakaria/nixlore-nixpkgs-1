From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gst_all_1.gst-plugins-good: restore support for dlopen libsoup on Darwin
Date: Fri, 07 Jun 2024 03:48:47 +0000
Message-ID: <317737.rc1630610630@nixpkgs.nixlore.dev>
In-Reply-To: <317737.rc1630569660@nixpkgs.nixlore.dev>
References: <317737@nixpkgs.nixlore.dev> <317737.rc1630569660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317737#discussion_r1630610630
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

which libsoup the testcode is linking is irrelevant as the same issue happens when linking to libsoup_3 and then trying to dlopen libsoup_3 using the fullpath of a copy.

dlopen tests with libsoup_3
```console
$ $CC -Wall main.c -L$PWD/result/lib -Wl,-R$PWD/result/lib -lsoup-3.0 -o test -DSOUP3_PATH=\"$PWD/result/lib\" -DSOUP2_PATH=\"$PWD/result-2/lib\"
$ ./test
opened succeeded: libsoup-3.0.so.0
opened succeeded: libsoup-3.0.so
open failed:      libsoup-2.4.so.1
open failed:      libsoup-2.4.so
opened succeeded: /home/anna/src/dlopen/result/lib/libsoup-3.0.so.0
opened succeeded: /home/anna/src/dlopen/result/lib/libsoup-3.0.so
open failed:      /home/anna/src/dlopen/result-2/lib/libsoup-2.4.so.1
open failed:      /home/anna/src/dlopen/result-2/lib/libsoup-2.4.so
$ cp -r result/ libsoup3-copy
$ $CC -Wall main.c -L$PWD/result/lib -Wl,-R$PWD/result/lib -lsoup-3.0 -o test -DSOUP3_PATH=\"$PWD/libsoup3-copy/lib\" -DSOUP2_PATH=\"$PWD/result-2/lib\"
$ ./test
opened succeeded: libsoup-3.0.so.0
opened succeeded: libsoup-3.0.so
open failed:      libsoup-2.4.so.1
open failed:      libsoup-2.4.so
open failed:      /home/anna/src/dlopen/libsoup3-copy/lib/libsoup-3.0.so.0
open failed:      /home/anna/src/dlopen/libsoup3-copy/lib/libsoup-3.0.so
open failed:      /home/anna/src/dlopen/result-2/lib/libsoup-2.4.so.1
open failed:      /home/anna/src/dlopen/result-2/lib/libsoup-2.4.so
```

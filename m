From: "roosen" <roosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ghostscript crosscompile (to armv7l) is broken
Date: Thu, 10 Apr 2025 16:06:07 +0000
Message-ID: <362981.c2794373865@nixpkgs.nixlore.dev>
In-Reply-To: <362981@nixpkgs.nixlore.dev>
References: <362981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362981#issuecomment-2794373865
X-GitHub-Login: roosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I've figured out the root-cause, at least for the 10.04.0 version; it seems there are 2 parameter -mfpu=neon -mcpu=cortex-a53 which are given to the host compiler, causing the "deflate in -lz" to fail:

```
configure:9883: checking for deflate in -lz
configure:9906: /usr/bin/gcc -o conftest -O2 -I/home/br-user/buildroot/output/host/include -L/home/br-user/buildroot/output/host/lib -Wl,-rpath,/home/br-user/buildroot/output/host/lib -DNOCONTRIB -DHAVE_RESTRICT=1   -mfpu=neon -mcpu=cortex-a53 conftest.c -lz  -lm -ldl  >&5
gcc: warning: '-mcpu=' is deprecated; use '-mtune=' or '-march=' instead
gcc: error: unrecognized command-line option '-mfpu=neon'
configure:9906: $? = 1
```
The 10.03.0 version did not have these:
```
configure:9850: checking for deflate in -lz
configure:9873: /usr/bin/gcc -o conftest -O2 -I/home/br-user/buildroot/output/host/include -L/home/br-user/buildroot/output/host/lib -Wl,-rpath,/home/br-user/buildroot/output/host/lib -DNOCONTRIB -DHAVE_RESTRICT=1   conftest.c -lz  -lm -ldl  >&5
configure:9873: $? = 0
```

This seems to be triggered by a bug in the `configure.ac` file. Following patch worked for me:
```diff
--- a/configure
+++ b/configure
@@ -8363,6 +8363,7 @@ printf "%s\n" "no" >&6; }
           fi
 
           CXXFLAGS="$save_cxxflags"
+          LDFLAGS="$save_ldflags"
 
           OCR_VERSION=1
           OCR_SHARED=0
--- a/configure.ac
+++ b/configure.ac
@@ -1038,6 +1038,7 @@ if test x$with_tesseract != xno; then
           fi
 
           CXXFLAGS="$save_cxxflags"
+          LDFLAGS="$save_ldflags"
 
           OCR_VERSION=1
           OCR_SHARED=0
```

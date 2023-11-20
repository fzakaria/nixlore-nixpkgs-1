From: "andrewbaxter" <andrewbaxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dbus-cplusplus aarch64
Date: Mon, 20 Nov 2023 14:17:36 +0000
Message-ID: <268533.c1819151228@nixpkgs.nixlore.dev>
In-Reply-To: <268533@nixpkgs.nixlore.dev>
References: <268533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268533#issuecomment-1819151228
X-GitHub-Login: andrewbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CXX_FOR_BUILD is actually what it should be using I guess, but it looks like somewhere else sets `CXX_FOR_BUILD` to `CXX`, hence why the later `CXX = CXX_FOR_BUILD` doesn't help.

I tried adding the autoconf-archive `ax_prog_cxx_for_build.m4` macro like
```
          (final: prev: {
            dbus_cplusplus = prev.dbus_cplusplus.overrideAttrs (old: {
              nativeBuildInputs = old.nativeBuildInputs ++ [
                pkgs.autoreconfHook
              ];
              patches = old.patches ++ [
                ./dbus-cplusplus-tools-cxx.patch
              ];
              preAutoreconf = ''
                cp ${./ax_prog_cxx_for_build.m4} m4/
              '';
            });
          })
```
with
```
diff -Naur libdbus-c++-0.9.0.ori/configure.ac libdbus-c++-0.9.0/configure.ac
--- libdbus-c++-0.9.0.ori/configure.ac	2016-11-15 14:25:36.085882774 +0100
+++ libdbus-c++-0.9.0/configure.ac	2016-11-15 14:27:08.814568717 +0100
@@ -64,9 +64,8 @@
 AC_PROG_CC
 AC_PROG_CXX
 
-CXX_FOR_BUILD=${CXX_FOR_BUILD-${CXX}}
-AC_SUBST(CXX_FOR_BUILD)
+AC_PROG_CXX_FOR_BUILD

 AM_PROG_LIBTOOL
 
 PKG_PROG_PKG_CONFIG
diff -Naur libdbus-c++-0.9.0.ori/tools/Makefile.am libdbus-c++-0.9.0/tools/Makefile.am
--- libdbus-c++-0.9.0.ori/tools/Makefile.am	2016-11-15 14:25:36.089882803 +0100
+++ libdbus-c++-0.9.0/tools/Makefile.am	2016-11-15 14:26:19.454203583 +0100
@@ -1,7 +1,5 @@
 # hacky, but ...
 
-CXX = $(CXX_FOR_BUILD)
-
 AM_CPPFLAGS = \
 	$(dbus_CFLAGS) \
 	$(xml_CFLAGS) \
```

but getting
```
./configure: line 6474: AX_PROG_CC_FOR_BUILD: command not found
checking how to run the C++ preprocessor... aarch64-unknown-linux-gnu-g++ -E
checking for x86_64-unknown-linux-gnu-g++... no
checking for x86_64-unknown-linux-gnu-c++... no
...
checking for g++... no
checking for c++... no
...
configure: error: C++ preprocessor "/lib/cpp" fails sanity check
```
Not sure about the `AX_PROG_CC_FOR_BUILD` thing when it's apparently running it, it seems like I just need some more native inputs here.

From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libvirt (darwin)
Date: Sun, 03 Nov 2024 14:24:22 +0000
Message-ID: <353396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353396
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *X*

### Build log

https://hydra.nixos.org/job/nixpkgs/staging-next/libvirt.aarch64-darwin
```
clang -Isrc/util/libvirt_util.a.p -Isrc/util -I../src/util -Iinclude -I../include -Isrc -I../src -I. -I.. -I/nix/store/48vq8kbm919swql77jxr1b4iq3lcf2ff-gnutls-3.8.6-dev/include -I/nix/store/qqykkpgl0f02cyx8c2pzssb3mn8mvp1g-glib-2.82.1-dev/include/glib-2.0 -I/nix/store/6a4qvifcnrd42jd6fb8vrxm4a5d7rp2d-glib-2.82.1/lib/glib-2.0/include -I/nix/store/qqykkpgl0f02cyx8c2pzssb3mn8mvp1g-glib-2.82.1-dev/include -I/nix/store/qqykkpgl0f02cyx8c2pzssb3mn8mvp1g-glib-2.82.1-dev/include/gio-unix-2.0 -I/nix/store/j5jncsgnbi91i46znqagnphh15ncyqy2-libxml2-2.13.4-dev/include/libxml2 -I/nix/store/sn1sbyr6a5j2k5hxs8vmc649wk1w5w9x-yajl-2.1.0-unstable-2024-02-01/include -fdiagnostics-color=always -Wall -Winvalid-pch -Wextra -std=gnu99 -fasynchronous-unwind-tables -fexceptions -fno-common -Wabsolute-value -Waddress -Waddress-of-packed-member -Walloca -Wattribute-warning -Wattributes -Wbool-operation -Wbuiltin-macro-redefined -Wcast-align -Wno-cast-function-type -Wchar-subscripts -Wcomment -Wcomments -Wcpp -Wdangling-else -Wdate-time -Wdeclaration-after-statement -Wdeprecated-declarations -Wdiv-by-zero -Wduplicate-decl-specifier -Wempty-body -Wendif-labels -Wexpansion-to-defined -Wformat-extra-args -Wno-format-nonliteral -Wformat-security -Wformat-y2k -Wformat-zero-length -Wframe-address -Wframe-larger-than=2048 -Wfree-nonheap-object -Wignored-attributes -Wignored-qualifiers -Wimplicit -Wimplicit-function-declaration -Wimplicit-int -Wincompatible-pointer-types -Winit-self -Winline -Wint-conversion -Wint-in-bool-context -Wint-to-pointer-cast -Winvalid-pch -Wlogical-not-parentheses -Wmain -Wmemset-transposed-args -Wmisleading-indentation -Wmissing-braces -Wmissing-declarations -Wmissing-field-initializers -Wmissing-include-dirs -Wmissing-prototypes -Wmultichar -Wnarrowing -Wnested-externs -Wnonnull -Wnull-dereference -Wodr -Wold-style-definition -Woverflow -Woverride-init -Wparentheses -Wpointer-arith -Wpointer-compare -Wpointer-sign -Wpointer-to-int-cast -Wpragmas -Wpsabi -Wreturn-local-addr -Wreturn-type -Wsequence-point -Wshadow -Wshift-count-negative -Wshift-count-overflow -Wshift-negative-value -Wno-sign-compare -Wsizeof-array-argument -Wsizeof-pointer-div -Wsizeof-pointer-memaccess -Wstrict-aliasing -Wstrict-prototypes -Wswitch -Wswitch-bool -Wswitch-enum -Wtautological-compare -Wtrigraphs -Wtype-limits -Wno-typedef-redefinition -Wuninitialized -Wunknown-pragmas -Wunused -Wunused-but-set-parameter -Wunused-but-set-variable -Wunused-function -Wunused-label -Wunused-local-typedefs -Wunused-parameter -Wunused-result -Wunused-value -Wunused-variable -Wvarargs -Wvariadic-macros -Wvla -Wvolatile-register-var -Wwrite-strings -fstack-protector-strong -Wdouble-promotion -Wno-unused-function -DIN_LIBVIRT '-Dabs_top_builddir="/private/tmp/nix-build-libvirt-10.5.0.drv-0/source/build"' '-Dabs_top_srcdir="/private/tmp/nix-build-libvirt-10.5.0.drv-0/source"' -MD -MQ src/util/libvirt_util.a.p/vireventthread.c.o -MF src/util/libvirt_util.a.p/vireventthread.c.o.d -o src/util/libvirt_util.a.p/vireventthread.c.o -c ../src/util/vireventthread.c
../src/util/vireventthread.c:35:49: error: too many arguments provided to function-like macro invocation
G_DEFINE_TYPE(virEventThread, vir_event_thread, G_TYPE_OBJECT)
                                                ^
/nix/store/qqykkpgl0f02cyx8c2pzssb3mn8mvp1g-glib-2.82.1-dev/include/glib-2.0/gobject/gtype.h:189:25: note: expanded from macro 'G_TYPE_OBJECT'
#define G_TYPE_OBJECT                   G_TYPE_MAKE_FUNDAMENTAL (20)
                                        ^
/nix/store/qqykkpgl0f02cyx8c2pzssb3mn8mvp1g-glib-2.82.1-dev/include/glib-2.0/gobject/gtype.h:227:36: note: expanded from macro 'G_TYPE_MAKE_FUNDAMENTAL'
#define G_TYPE_MAKE_FUNDAMENTAL(x)      ((GType) ((x) << G_TYPE_FUNDAMENTAL_SHIFT))
                                        ^
/nix/store/qqykkpgl0f02cyx8c2pzssb3mn8mvp1g-glib-2.82.1-dev/include/glib-2.0/gobject/gtype.h:2281:9: note: macro '_G_DEFINE_TYPE_EXTENDED_BEGIN_PRE' defined here
#define _G_DEFINE_TYPE_EXTENDED_BEGIN_PRE(TypeName, type_name) \
        ^
../src/util/vireventthread.c:35:1: error: unknown type name '_G_DEFINE_TYPE_EXTENDED_BEGIN_PRE'
G_DEFINE_TYPE(virEventThread, vir_event_thread, G_TYPE_OBJECT)
```
### Additional context

This broke in the last staging cycle. I also noticed that `glib` was upgraded from 2.80.4 to 2.82.1 in the same cycle.

### Notify maintainers

@fpletz @globin @lovesegfault

### Metadata

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/353396

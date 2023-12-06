From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Switch most users from abandoned `libelf` to `elfutils`
Date: Wed, 06 Dec 2023 18:52:12 +0000
Message-ID: <271473.c1843505421@nixpkgs.nixlore.dev>
In-Reply-To: <271473@nixpkgs.nixlore.dev>
References: <271473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271473#issuecomment-1843505421
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's an example of a patch that failed to build with the trivial change to just use `elfutils`: [odp-dpdk-elfutils.patch](https://github.com/NixOS/nixpkgs/files/13588924/odp-dpdk-elfutils.patch)
```diff
diff --git a/pkgs/os-specific/linux/odp-dpdk/default.nix b/pkgs/os-specific/linux/odp-dpdk/default.nix
index 7ac560824db8..f7b6276eade7 100644
--- a/pkgs/os-specific/linux/odp-dpdk/default.nix
+++ b/pkgs/os-specific/linux/odp-dpdk/default.nix
@@ -11,7 +11,7 @@
 , openssl
 , zlib
 , libbsd
-, libelf
+, elfutils
 , jansson
 , libnl
 }:
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
     openssl
     zlib
     libbsd
-    libelf
+    elfutils
     jansson
     libbpf
     libnl
```

It fails with this:

```
checking for libdpdk... no
configure: error: in `/build/odp-dpdk-1.42.0.0_DPDK_22.11':
configure: error: Could not locate system DPDK library directory
```

Which comes from [odp_dpdk.m4](https://github.com/OpenDataPlane/odp/blob/28249252309e60bf954f5da06de112c676a313fd/m4/odp_dpdk.m4#L139-L159):

```m4
# _ODP_DPDK_LEGACY_SYSTEM(ACTION-IF-FOUND, ACTION-IF-NOT-FOUND)
# ------------------------------------------------------------------------
# Locate DPDK installation
AC_DEFUN([_ODP_DPDK_LEGACY_SYSTEM], [dnl
    DPDK_CFLAGS="-isystem /usr/include/dpdk"
    DPDK_LDFLAGS=""
    DPDK_LIB_PATH="`$CC $AM_CFLAGS $CFLAGS $AM_LDFLAGS $LDFLAGS --print-file-name=libdpdk.so`"
    if test "$DPDK_LIB_PATH" = "libdpdk.so" ; then
        DPDK_LIB_PATH="`$CC $AM_CFLAGS $CFLAGS $AM_LDFLAGS $LDFLAGS --print-file-name=libdpdk.a`"
        AS_IF([test "$DPDK_LIB_PATH" = "libdpdk.a"],
           [AC_MSG_FAILURE([Could not locate system DPDK library directory])])
    else
        DPDK_SHARED=yes
    fi
    DPDK_LIB_PATH=`AS_DIRNAME(["$DPDK_LIB_PATH"])`
    DPDK_PMD_PATH="$DPDK_LIB_PATH"
    AS_IF([test "x$DPDK_SHARED" = "xyes"],
            [AC_MSG_NOTICE([Using shared DPDK library found at $DPDK_LIB_PATH])],
            [AC_MSG_NOTICE([Using static DPDK library found at $DPDK_LIB_PATH])])
    _ODP_DPDK_CHECK([$DPDK_CFLAGS], [$DPDK_LDFLAGS], [$1], [$2])
])
```

I don't understand why this is.

As soon as `zstd` is added to the buildInputs, it's able to find dpdk, and everything proceeds apace.

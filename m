From: "fzdslr-nw" <fzdslr@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] webrtc-audio-processing: set default to 2.1
Date: Tue, 29 Apr 2025 10:01:47 +0000
Message-ID: <402787.patch.67b1ef519f27@nixpkgs.nixlore.dev>
In-Reply-To: <402787@nixpkgs.nixlore.dev>
References: <402787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402787/commits/67b1ef519f2797d0cbeeb0cfce1d4a660f6a2a81
X-GitHub-Login: FZDSLR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../we/webrtc-audio-processing/0.3.nix        | 76 ++++++++++++++++++
 pkgs/by-name/we/webrtc-audio-processing/1.nix | 80 +++++++++++++++++++
 .../enable-powerpc.patch                      | 37 +++++++++
 .../enable-riscv.patch                        | 18 +++++
 .../we/webrtc-audio-processing/package.nix    | 55 +++++++++++++
 .../libraries/webrtc-audio-processing/0.3.nix | 76 ------------------
 .../webrtc-audio-processing/default.nix       | 80 -------------------
 .../enable-powerpc.patch                      | 37 ---------
 .../enable-riscv.patch                        | 18 -----
 pkgs/top-level/all-packages.nix               |  8 +-
 10 files changed, 268 insertions(+), 217 deletions(-)
 create mode 100644 pkgs/by-name/we/webrtc-audio-processing/0.3.nix
 create mode 100644 pkgs/by-name/we/webrtc-audio-processing/1.nix
 create mode 100644 pkgs/by-name/we/webrtc-audio-processing/enable-powerpc.patch
 create mode 100644 pkgs/by-name/we/webrtc-audio-processing/enable-riscv.patch
 create mode 100644 pkgs/by-name/we/webrtc-audio-processing/package.nix
 delete mode 100644 pkgs/development/libraries/webrtc-audio-processing/0.3.nix
 delete mode 100644 pkgs/development/libraries/webrtc-audio-processing/default.nix
 delete mode 100644 pkgs/development/libraries/webrtc-audio-processing/enable-powerpc.patch
 delete mode 100644 pkgs/development/libraries/webrtc-audio-processing/enable-riscv.patch

diff --git a/pkgs/by-name/we/webrtc-audio-processing/0.3.nix b/pkgs/by-name/we/webrtc-audio-processing/0.3.nix
new file mode 100644
index 000000000000..b64d19521905
--- /dev/null
+++ b/pkgs/by-name/we/webrtc-audio-processing/0.3.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  fetchpatch,
+  autoreconfHook,
+  pkg-config,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "webrtc-audio-processing";
+  version = "0.3.1";
+
+  src = fetchurl {
+    url = "https://freedesktop.org/software/pulseaudio/webrtc-audio-processing/webrtc-audio-processing-${version}.tar.xz";
+    sha256 = "1gsx7k77blfy171b6g3m0k0s0072v6jcawhmx1kjs9w5zlwdkzd0";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  patches = [
+    ./enable-riscv.patch
+    ./enable-powerpc.patch
+    # big-endian support, from https://gitlab.freedesktop.org/pulseaudio/pulseaudio/-/issues/127
+    (fetchpatch {
+      name = "0001-webrtc-audio-processing-big-endian.patch";
+      url = "https://gitlab.freedesktop.org/pulseaudio/pulseaudio/uploads/2994c0512aaa76ebf41ce11c7b9ba23e/webrtc-audio-processing-0.2-big-endian.patch";
+      hash = "sha256-zVAj9H8SJureQd0t5O5v1je4ia8/gHJOXYxuEBEB6gg=";
+    })
+    (fetchpatch {
+      url = "https://raw.githubusercontent.com/freebsd/freebsd-ports/2f3c3b1d9dadc25356da4b612130bf4dea27b817/audio/webrtc-audio-processing0/files/patch-configure.ac";
+      hash = "sha256-IOSW3ZLIuRXY/M+MU813M9o0Vu4mcGoAtdNRlJwESHw=";
+      extraPrefix = "";
+    })
+    (fetchpatch {
+      url = "https://raw.githubusercontent.com/freebsd/freebsd-ports/27f26f19a34755fe4b939a7210d8ba7ee9358a0d/audio/webrtc-audio-processing0/files/patch-webrtc_base_stringutils.h";
+      hash = "sha256-j85CdFpDIPhhEquwA3P0r5djnMEGVnvfsPM2bYbURt8=";
+      extraPrefix = "";
+    })
+    (fetchpatch {
+      url = "https://raw.githubusercontent.com/freebsd/freebsd-ports/0d316feccaf89c1bd804d6001274426a7135c93a/audio/webrtc-audio-processing0/files/patch-webrtc_base_platform__thread.cc";
+      hash = "sha256-MsZtNWv3bwxJLxpQaMqj34XIBhqAaO2NkBHjlFWZreA=";
+      extraPrefix = "";
+    })
+  ];
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+
+  patchPhase = lib.optionalString stdenv.hostPlatform.isMusl ''
+    substituteInPlace webrtc/base/checks.cc --replace 'defined(__UCLIBC__)' 1
+  '';
+
+  enableParallelBuilding = true;
+
+  meta = with lib; {
+    homepage = "https://www.freedesktop.org/software/pulseaudio/webrtc-audio-processing";
+    description = "More Linux packaging friendly copy of the AudioProcessing module from the WebRTC project";
+    license = licenses.bsd3;
+    # https://gitlab.freedesktop.org/pulseaudio/webrtc-audio-processing/-/blob/v0.3.1/webrtc/typedefs.h
+    # + our patches
+    platforms = intersectLists platforms.unix (
+      platforms.arm
+      ++ platforms.aarch64
+      ++ platforms.mips
+      ++ platforms.power
+      ++ platforms.riscv
+      ++ platforms.x86
+    );
+  };
+}
diff --git a/pkgs/by-name/we/webrtc-audio-processing/1.nix b/pkgs/by-name/we/webrtc-audio-processing/1.nix
new file mode 100644
index 000000000000..ccda7ac4af67
--- /dev/null
+++ b/pkgs/by-name/we/webrtc-audio-processing/1.nix
@@ -0,0 +1,80 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  fetchurl,
+  abseil-cpp,
+  meson,
+  ninja,
+  pkg-config,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "webrtc-audio-processing";
+  version = "1.3";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    owner = "pulseaudio";
+    repo = "webrtc-audio-processing";
+    rev = "v${version}";
+    hash = "sha256-8CDt4kMt2Owzyv22dqWIcFuHeg4Y3FxB405cLw3FZ+g=";
+  };
+
+  patches = [
+    # Fix an include oppsie that happens to not happen on glibc
+    # https://gitlab.freedesktop.org/pulseaudio/webrtc-audio-processing/-/merge_requests/38
+    (fetchurl {
+      url = "https://git.alpinelinux.org/aports/plain/community/webrtc-audio-processing-1/0001-rtc_base-Include-stdint.h-to-fix-build-failures.patch?id=625e19c19972e69e034c0870a31b375833d1ab5d";
+      hash = "sha256-9nI22SJoU0H3CzsPSAObtCFTadtvkzdnqIh6mxmUuds=";
+    })
+    # Add loongarch64 support
+    (fetchurl {
+      url = "https://gitlab.alpinelinux.org/alpine/aports/-/raw/0630fa25465530c0e7358f00016bdc812894f67f/community/webrtc-audio-processing-1/add-loongarch-support.patch";
+      hash = "sha256-Cn3KwKSSV/QJm1JW0pkEWB6OmeA0fRlVkiMU8OzXNzY=";
+    })
+  ];
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  propagatedBuildInputs = [
+    abseil-cpp
+  ];
+
+  env = lib.optionalAttrs stdenv.hostPlatform.isx86_32 {
+    # https://gitlab.freedesktop.org/pulseaudio/webrtc-audio-processing/-/issues/5
+    NIX_CFLAGS_COMPILE = "-msse2";
+  };
+
+  meta = with lib; {
+    homepage = "https://www.freedesktop.org/software/pulseaudio/webrtc-audio-processing";
+    description = "More Linux packaging friendly copy of the AudioProcessing module from the WebRTC project";
+    license = licenses.bsd3;
+    platforms =
+      intersectLists
+        # https://gitlab.freedesktop.org/pulseaudio/webrtc-audio-processing/-/blob/master/meson.build
+        (platforms.darwin ++ platforms.linux ++ platforms.windows)
+        # https://gitlab.freedesktop.org/pulseaudio/webrtc-audio-processing/-/blob/master/webrtc/rtc_base/system/arch.h
+        (
+          platforms.arm
+          ++ platforms.aarch64
+          ++ platforms.loongarch64
+          ++ platforms.mips
+          ++ platforms.power
+          ++ platforms.riscv
+          ++ platforms.x86
+        );
+    # BE platforms are unsupported
+    # https://gitlab.freedesktop.org/pulseaudio/webrtc-audio-processing/-/issues/31
+    badPlatforms = platforms.bigEndian;
+  };
+}
diff --git a/pkgs/by-name/we/webrtc-audio-processing/enable-powerpc.patch b/pkgs/by-name/we/webrtc-audio-processing/enable-powerpc.patch
new file mode 100644
index 000000000000..636cae4df854
--- /dev/null
+++ b/pkgs/by-name/we/webrtc-audio-processing/enable-powerpc.patch
@@ -0,0 +1,37 @@
+This patch was extracted from the Gentoo powerpc64le-qtwebengine
+patchset, referenced here:
+
+  https://gitweb.gentoo.org/repo/gentoo.git/tree/dev-qt/qtwebengine/qtwebengine-5.15.3_p20220406.ebuild
+
+and downloaded from here:
+
+  https://dev.gentoo.org/~asturm/distfiles/${PN}-5.15.3_p20220406-patchset.tar.xz
+
+From 4bbb4482e14ad27cf0bd5032b1b5d4abba29dc99 Mon Sep 17 00:00:00 2001
+From: Georgy Yakovlev <gyakovlev@gentoo.org>
+Date: Fri, 27 Nov 2020 13:05:45 -0800
+Subject: [PATCH] 5.15.2 ppc64le patchet
+
+diff --git a/webrtc/typedefs.h b/webrtc/typedefs.h
+index ce1f3e8..fd39a16 100644
+--- a/webrtc/typedefs.h
++++ b/webrtc/typedefs.h
+@@ -38,6 +38,18 @@
+ #define WEBRTC_ARCH_X86
+ #define WEBRTC_ARCH_32_BITS
+ #define WEBRTC_ARCH_LITTLE_ENDIAN
++#elif defined(__PPC__)
++#define WEBRTC_ARCH_PPC_FAMILY
++#if __BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__
++#define WEBRTC_ARCH_LITTLE_ENDIAN
++#else
++#define WEBRTC_ARCH_BIG_ENDIAN
++#endif
++#if defined(__LP64__)
++#define WEBRTC_ARCH_64_BITS
++#else
++#define WEBRTC_ARCH_32_BITS
++#endif
+ #elif defined(__ARMEL__)
+ // TODO(ajm): We'd prefer to control platform defines here, but this is
+ // currently provided by the Android makefiles. Commented to avoid duplicate
diff --git a/pkgs/by-name/we/webrtc-audio-processing/enable-riscv.patch b/pkgs/by-name/we/webrtc-audio-processing/enable-riscv.patch
new file mode 100644
index 000000000000..d61c33548a73
--- /dev/null
+++ b/pkgs/by-name/we/webrtc-audio-processing/enable-riscv.patch
@@ -0,0 +1,18 @@
+diff --git a/webrtc/typedefs.h b/webrtc/typedefs.h
+index d875490..ce1f3e8 100644
+--- a/webrtc/typedefs.h
++++ b/webrtc/typedefs.h
+@@ -26,6 +26,13 @@
+ #elif defined(__aarch64__)
+ #define WEBRTC_ARCH_64_BITS
+ #define WEBRTC_ARCH_LITTLE_ENDIAN
++#elif defined(__riscv) || defined(__riscv__)
++#define WEBRTC_ARCH_LITTLE_ENDIAN
++#if __riscv_xlen == 64
++#define WEBRTC_ARCH_64_BITS
++#else
++#define WEBRTC_ARCH_32_BITS
++#endif
+ #elif defined(_M_IX86) || defined(__i386__)
+ #define WEBRTC_ARCH_X86_FAMILY
+ #define WEBRTC_ARCH_X86
diff --git a/pkgs/by-name/we/webrtc-audio-processing/package.nix b/pkgs/by-name/we/webrtc-audio-processing/package.nix
new file mode 100644
index 000000000000..8f8a8c9ff2f9
--- /dev/null
+++ b/pkgs/by-name/we/webrtc-audio-processing/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  abseil-cpp,
+  meson,
+  ninja,
+  pkg-config,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "webrtc-audio-processing";
+  version = "2.1";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    owner = "pulseaudio";
+    repo = "webrtc-audio-processing";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-YR4ELukJgHMbfe80H+r8OiaZUCAqefGXmVOaTVVgOqA=";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  propagatedBuildInputs = [
+    abseil-cpp
+  ];
+
+  mesonFlags = lib.lists.optional (!stdenv.hostPlatform.isAarch64) "-Dneon=disabled";
+
+  meta = {
+    homepage = "https://www.freedesktop.org/software/pulseaudio/webrtc-audio-processing";
+    description = "More Linux packaging friendly copy of the AudioProcessing module from the WebRTC project";
+    license = lib.licenses.bsd3;
+    platforms =
+      with lib.platforms;
+      lib.intersectLists
+        # https://gitlab.freedesktop.org/pulseaudio/webrtc-audio-processing/-/blob/master/webrtc/rtc_base/system/arch.h
+        (arm ++ aarch64 ++ mips ++ power ++ riscv ++ x86 ++ loongarch64)
+        # https://gitlab.freedesktop.org/pulseaudio/webrtc-audio-processing/-/blob/master/meson.build
+        (linux ++ windows ++ freebsd ++ netbsd ++ openbsd ++ darwin);
+    # BE platforms are unsupported
+    # https://gitlab.freedesktop.org/pulseaudio/webrtc-audio-processing/-/issues/31
+    badPlatforms = lib.platforms.bigEndian;
+  };
+})
diff --git a/pkgs/development/libraries/webrtc-audio-processing/0.3.nix b/pkgs/development/libraries/webrtc-audio-processing/0.3.nix
deleted file mode 100644
index b64d19521905..000000000000
--- a/pkgs/development/libraries/webrtc-audio-processing/0.3.nix
+++ /dev/null
@@ -1,76 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  fetchpatch,
-  autoreconfHook,
-  pkg-config,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "webrtc-audio-processing";
-  version = "0.3.1";
-
-  src = fetchurl {
-    url = "https://freedesktop.org/software/pulseaudio/webrtc-audio-processing/webrtc-audio-processing-${version}.tar.xz";
-    sha256 = "1gsx7k77blfy171b6g3m0k0s0072v6jcawhmx1kjs9w5zlwdkzd0";
-  };
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  patches = [
-    ./enable-riscv.patch
-    ./enable-powerpc.patch
-    # big-endian support, from https://gitlab.freedesktop.org/pulseaudio/pulseaudio/-/issues/127
-    (fetchpatch {
-      name = "0001-webrtc-audio-processing-big-endian.patch";
-      url = "https://gitlab.freedesktop.org/pulseaudio/pulseaudio/uploads/2994c0512aaa76ebf41ce11c7b9ba23e/webrtc-audio-processing-0.2-big-endian.patch";
-      hash = "sha256-zVAj9H8SJureQd0t5O5v1je4ia8/gHJOXYxuEBEB6gg=";
-    })
-    (fetchpatch {
-      url = "https://raw.githubusercontent.com/freebsd/freebsd-ports/2f3c3b1d9dadc25356da4b612130bf4dea27b817/audio/webrtc-audio-processing0/files/patch-configure.ac";
-      hash = "sha256-IOSW3ZLIuRXY/M+MU813M9o0Vu4mcGoAtdNRlJwESHw=";
-      extraPrefix = "";
-    })
-    (fetchpatch {
-      url = "https://raw.githubusercontent.com/freebsd/freebsd-ports/27f26f19a34755fe4b939a7210d8ba7ee9358a0d/audio/webrtc-audio-processing0/files/patch-webrtc_base_stringutils.h";
-      hash = "sha256-j85CdFpDIPhhEquwA3P0r5djnMEGVnvfsPM2bYbURt8=";
-      extraPrefix = "";
-    })
-    (fetchpatch {
-      url = "https://raw.githubusercontent.com/freebsd/freebsd-ports/0d316feccaf89c1bd804d6001274426a7135c93a/audio/webrtc-audio-processing0/files/patch-webrtc_base_platform__thread.cc";
-      hash = "sha256-MsZtNWv3bwxJLxpQaMqj34XIBhqAaO2NkBHjlFWZreA=";
-      extraPrefix = "";
-    })
-  ];
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-  ];
-
-  patchPhase = lib.optionalString stdenv.hostPlatform.isMusl ''
-    substituteInPlace webrtc/base/checks.cc --replace 'defined(__UCLIBC__)' 1
-  '';
-
-  enableParallelBuilding = true;
-
-  meta = with lib; {
-    homepage = "https://www.freedesktop.org/software/pulseaudio/webrtc-audio-processing";
-    description = "More Linux packaging friendly copy of the AudioProcessing module from the WebRTC project";
-    license = licenses.bsd3;
-    # https://gitlab.freedesktop.org/pulseaudio/webrtc-audio-processing/-/blob/v0.3.1/webrtc/typedefs.h
-    # + our patches
-    platforms = intersectLists platforms.unix (
-      platforms.arm
-      ++ platforms.aarch64
-      ++ platforms.mips
-      ++ platforms.power
-      ++ platforms.riscv
-      ++ platforms.x86
-    );
-  };
-}
diff --git a/pkgs/development/libraries/webrtc-audio-processing/default.nix b/pkgs/development/libraries/webrtc-audio-processing/default.nix
deleted file mode 100644
index ccda7ac4af67..000000000000
--- a/pkgs/development/libraries/webrtc-audio-processing/default.nix
+++ /dev/null
@@ -1,80 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  fetchurl,
-  abseil-cpp,
-  meson,
-  ninja,
-  pkg-config,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "webrtc-audio-processing";
-  version = "1.3";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.freedesktop.org";
-    owner = "pulseaudio";
-    repo = "webrtc-audio-processing";
-    rev = "v${version}";
-    hash = "sha256-8CDt4kMt2Owzyv22dqWIcFuHeg4Y3FxB405cLw3FZ+g=";
-  };
-
-  patches = [
-    # Fix an include oppsie that happens to not happen on glibc
-    # https://gitlab.freedesktop.org/pulseaudio/webrtc-audio-processing/-/merge_requests/38
-    (fetchurl {
-      url = "https://git.alpinelinux.org/aports/plain/community/webrtc-audio-processing-1/0001-rtc_base-Include-stdint.h-to-fix-build-failures.patch?id=625e19c19972e69e034c0870a31b375833d1ab5d";
-      hash = "sha256-9nI22SJoU0H3CzsPSAObtCFTadtvkzdnqIh6mxmUuds=";
-    })
-    # Add loongarch64 support
-    (fetchurl {
-      url = "https://gitlab.alpinelinux.org/alpine/aports/-/raw/0630fa25465530c0e7358f00016bdc812894f67f/community/webrtc-audio-processing-1/add-loongarch-support.patch";
-      hash = "sha256-Cn3KwKSSV/QJm1JW0pkEWB6OmeA0fRlVkiMU8OzXNzY=";
-    })
-  ];
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-  ];
-
-  propagatedBuildInputs = [
-    abseil-cpp
-  ];
-
-  env = lib.optionalAttrs stdenv.hostPlatform.isx86_32 {
-    # https://gitlab.freedesktop.org/pulseaudio/webrtc-audio-processing/-/issues/5
-    NIX_CFLAGS_COMPILE = "-msse2";
-  };
-
-  meta = with lib; {
-    homepage = "https://www.freedesktop.org/software/pulseaudio/webrtc-audio-processing";
-    description = "More Linux packaging friendly copy of the AudioProcessing module from the WebRTC project";
-    license = licenses.bsd3;
-    platforms =
-      intersectLists
-        # https://gitlab.freedesktop.org/pulseaudio/webrtc-audio-processing/-/blob/master/meson.build
-        (platforms.darwin ++ platforms.linux ++ platforms.windows)
-        # https://gitlab.freedesktop.org/pulseaudio/webrtc-audio-processing/-/blob/master/webrtc/rtc_base/system/arch.h
-        (
-          platforms.arm
-          ++ platforms.aarch64
-          ++ platforms.loongarch64
-          ++ platforms.mips
-          ++ platforms.power
-          ++ platforms.riscv
-          ++ platforms.x86
-        );
-    # BE platforms are unsupported
-    # https://gitlab.freedesktop.org/pulseaudio/webrtc-audio-processing/-/issues/31
-    badPlatforms = platforms.bigEndian;
-  };
-}
diff --git a/pkgs/development/libraries/webrtc-audio-processing/enable-powerpc.patch b/pkgs/development/libraries/webrtc-audio-processing/enable-powerpc.patch
deleted file mode 100644
index 636cae4df854..000000000000
--- a/pkgs/development/libraries/webrtc-audio-processing/enable-powerpc.patch
+++ /dev/null
@@ -1,37 +0,0 @@
-This patch was extracted from the Gentoo powerpc64le-qtwebengine
-patchset, referenced here:
-
-  https://gitweb.gentoo.org/repo/gentoo.git/tree/dev-qt/qtwebengine/qtwebengine-5.15.3_p20220406.ebuild
-
-and downloaded from here:
-
-  https://dev.gentoo.org/~asturm/distfiles/${PN}-5.15.3_p20220406-patchset.tar.xz
-
-From 4bbb4482e14ad27cf0bd5032b1b5d4abba29dc99 Mon Sep 17 00:00:00 2001
-From: Georgy Yakovlev <gyakovlev@gentoo.org>
-Date: Fri, 27 Nov 2020 13:05:45 -0800
-Subject: [PATCH] 5.15.2 ppc64le patchet
-
-diff --git a/webrtc/typedefs.h b/webrtc/typedefs.h
-index ce1f3e8..fd39a16 100644
---- a/webrtc/typedefs.h
-+++ b/webrtc/typedefs.h
-@@ -38,6 +38,18 @@
- #define WEBRTC_ARCH_X86
- #define WEBRTC_ARCH_32_BITS
- #define WEBRTC_ARCH_LITTLE_ENDIAN
-+#elif defined(__PPC__)
-+#define WEBRTC_ARCH_PPC_FAMILY
-+#if __BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__
-+#define WEBRTC_ARCH_LITTLE_ENDIAN
-+#else
-+#define WEBRTC_ARCH_BIG_ENDIAN
-+#endif
-+#if defined(__LP64__)
-+#define WEBRTC_ARCH_64_BITS
-+#else
-+#define WEBRTC_ARCH_32_BITS
-+#endif
- #elif defined(__ARMEL__)
- // TODO(ajm): We'd prefer to control platform defines here, but this is
- // currently provided by the Android makefiles. Commented to avoid duplicate
diff --git a/pkgs/development/libraries/webrtc-audio-processing/enable-riscv.patch b/pkgs/development/libraries/webrtc-audio-processing/enable-riscv.patch
deleted file mode 100644
index d61c33548a73..000000000000
--- a/pkgs/development/libraries/webrtc-audio-processing/enable-riscv.patch
+++ /dev/null
@@ -1,18 +0,0 @@
-diff --git a/webrtc/typedefs.h b/webrtc/typedefs.h
-index d875490..ce1f3e8 100644
---- a/webrtc/typedefs.h
-+++ b/webrtc/typedefs.h
-@@ -26,6 +26,13 @@
- #elif defined(__aarch64__)
- #define WEBRTC_ARCH_64_BITS
- #define WEBRTC_ARCH_LITTLE_ENDIAN
-+#elif defined(__riscv) || defined(__riscv__)
-+#define WEBRTC_ARCH_LITTLE_ENDIAN
-+#if __riscv_xlen == 64
-+#define WEBRTC_ARCH_64_BITS
-+#else
-+#define WEBRTC_ARCH_32_BITS
-+#endif
- #elif defined(_M_IX86) || defined(__i386__)
- #define WEBRTC_ARCH_X86_FAMILY
- #define WEBRTC_ARCH_X86
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ba7ccac4a017..b9db4647b34a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9718,12 +9718,8 @@ with pkgs;
     gtk3 = gtk4;
   };
 
-  webrtc-audio-processing_1 = callPackage ../development/libraries/webrtc-audio-processing { };
-  webrtc-audio-processing_0_3 =
-    callPackage ../development/libraries/webrtc-audio-processing/0.3.nix
-      { };
-  # bump when majoring of packages have updated
-  webrtc-audio-processing = webrtc-audio-processing_0_3;
+  webrtc-audio-processing_1 = callPackage ../by-name/we/webrtc-audio-processing/1.nix { };
+  webrtc-audio-processing_0_3 = callPackage ../by-name/we/webrtc-audio-processing/0.3.nix { };
 
   wlr-protocols = callPackage ../development/libraries/wlroots/protocols.nix { };
 

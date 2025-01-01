From: "sanana" <umutinanerdogan@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mlibc: init at 5.0.0
Date: Wed, 01 Jan 2025 10:57:36 +0000
Message-ID: <369923.patch.6da725c62910@nixpkgs.nixlore.dev>
In-Reply-To: <369923@nixpkgs.nixlore.dev>
References: <369923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369923/commits/6da725c629101d4cf0f0825db2208a43b665c48d
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...ove-unexpected-dynamic-entry-logging.patch |  23 ++++
 .../0002-rtld-ignore-supported-dt_flags.patch |  46 +++++++
 pkgs/by-name/ml/mlibc/package.nix             | 114 ++++++++++++++++++
 3 files changed, 183 insertions(+)
 create mode 100644 pkgs/by-name/ml/mlibc/0001-rtld-improve-unexpected-dynamic-entry-logging.patch
 create mode 100644 pkgs/by-name/ml/mlibc/0002-rtld-ignore-supported-dt_flags.patch
 create mode 100644 pkgs/by-name/ml/mlibc/package.nix

diff --git a/pkgs/by-name/ml/mlibc/0001-rtld-improve-unexpected-dynamic-entry-logging.patch b/pkgs/by-name/ml/mlibc/0001-rtld-improve-unexpected-dynamic-entry-logging.patch
new file mode 100644
index 000000000000..f9dd97c74f14
--- /dev/null
+++ b/pkgs/by-name/ml/mlibc/0001-rtld-improve-unexpected-dynamic-entry-logging.patch
@@ -0,0 +1,23 @@
+From cf78339c7ba5ad5571d4c66cbd8788ecaccf3bae Mon Sep 17 00:00:00 2001
+From: no92 <leo@managarm.org>
+Date: Wed, 25 Sep 2024 01:42:54 +0200
+Subject: [PATCH] options/rtdl: improve logging for unexpected interpreter
+ dynamic entries
+
+---
+ options/rtld/generic/main.cpp | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/options/rtld/generic/main.cpp b/options/rtld/generic/main.cpp
+index 3edd15ff90..9219ef0ffd 100644
+--- a/options/rtld/generic/main.cpp
++++ b/options/rtld/generic/main.cpp
+@@ -305,7 +305,7 @@ extern "C" void *interpreterMain(uintptr_t *entry_stack) {
+ 		case DT_PLTGOT:
+ 			continue;
+ 		default:
+-			__ensure(!"Unexpected dynamic entry in program interpreter");
++			mlibc::panicLogger() << "rtld: unexpected dynamic entry " << ent->d_tag << " in program interpreter" << frg::endlog;
+ 		}
+ 	}
+ 	__ensure(strtab_offset);
diff --git a/pkgs/by-name/ml/mlibc/0002-rtld-ignore-supported-dt_flags.patch b/pkgs/by-name/ml/mlibc/0002-rtld-ignore-supported-dt_flags.patch
new file mode 100644
index 000000000000..76bb15218489
--- /dev/null
+++ b/pkgs/by-name/ml/mlibc/0002-rtld-ignore-supported-dt_flags.patch
@@ -0,0 +1,46 @@
+From 50894ac109aa6ddb283e1b42ce5d64948542c8d0 Mon Sep 17 00:00:00 2001
+From: mintsuki <mintsuki@protonmail.com>
+Date: Thu, 17 Oct 2024 05:27:48 +0200
+Subject: [PATCH] rtld: Add list of supported DT_FLAGS{,_1} to ignore
+
+---
+ options/rtld/generic/main.cpp | 19 +++++++++++++++++++
+ 1 file changed, 19 insertions(+)
+
+diff --git a/options/rtld/generic/main.cpp b/options/rtld/generic/main.cpp
+index cfa2a6012f..68b447c22b 100644
+--- a/options/rtld/generic/main.cpp
++++ b/options/rtld/generic/main.cpp
+@@ -271,6 +271,11 @@ static frg::vector<frg::string_view, MemoryAllocator> parseList(frg::string_view
+ 	return list;
+ }
+ 
++#ifndef MLIBC_STATIC_BUILD
++static constexpr uint64_t supportedDtFlags = DF_BIND_NOW;
++static constexpr uint64_t supportedDtFlags1 = DF_1_NOW;
++#endif
++
+ extern "C" void *interpreterMain(uintptr_t *entry_stack) {
+ 	if(logEntryExit)
+ 		mlibc::infoLogger() << "Entering ld.so" << frg::endlog;
+@@ -337,6 +342,20 @@ extern "C" void *interpreterMain(uintptr_t *entry_stack) {
+ 		case DT_RELRENT:
+ 		case DT_PLTGOT:
+ 			continue;
++		case DT_FLAGS: {
++			if((ent->d_un.d_val & ~supportedDtFlags) == 0) {
++				continue;
++			}
++			mlibc::panicLogger() << "rtld: unexpected DT_FLAGS value of " << frg::hex_fmt(ent->d_un.d_val) << " in program interpreter" << frg::endlog;
++			break;
++		}
++		case DT_FLAGS_1: {
++			if((ent->d_un.d_val & ~supportedDtFlags1) == 0) {
++				continue;
++			}
++			mlibc::panicLogger() << "rtld: unexpected DT_FLAGS_1 value of " << frg::hex_fmt(ent->d_un.d_val) << " in program interpreter" << frg::endlog;
++			break;
++		}
+ 		default:
+ 			mlibc::panicLogger() << "rtld: unexpected dynamic entry " << ent->d_tag << " in program interpreter" << frg::endlog;
+ 		}
diff --git a/pkgs/by-name/ml/mlibc/package.nix b/pkgs/by-name/ml/mlibc/package.nix
new file mode 100644
index 000000000000..009618510d02
--- /dev/null
+++ b/pkgs/by-name/ml/mlibc/package.nix
@@ -0,0 +1,114 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  gtest,
+  linuxHeaders,
+}:
+
+let
+  cshim = fetchFromGitHub {
+    owner = "managarm";
+    repo = "cshim";
+    rev = "2ec3cf90aac9207ce54eee70aa013910f5a6d243";
+    sha256 = "sha256-uub+Yj4N7C6KZwPpBw87h3niWu2YiIFk13Cs8ozu1KY=";
+  };
+  cxxshim = fetchFromGitHub {
+    owner = "managarm";
+    repo = "cxxshim";
+    rev = "6f146a41dda736572879fc524cf729eb193dc0a6";
+    sha256 = "sha256-SSsS+WFR1Z8wT3fPxMpByWSc1WPnXAsyWHPyAH+86yA=";
+  };
+  frigg = fetchFromGitHub {
+    owner = "managarm";
+    repo = "frigg";
+    rev = "1a415d6bef3aecabe5a4663f569ed71fa91bd603";
+    sha256 = "sha256-KkffTJGBSI+bfGgyA8zrlsQo9GoA1s0p1YckgmvqYpE=";
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mlibc";
+  version = "5.0.0";
+
+  src = fetchFromGitHub {
+    owner = "managarm";
+    repo = "mlibc";
+    rev = "5.0.0";
+    sha256 = "sha256-r9AqtsgV3ESApyX4WrwnCn1uj3ncTQ8tU9eZGEV8zSY=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    gtest
+  ];
+
+  # patchelf adds entries it shouldn't to ld.so
+  dontPatchELF = true;
+
+  patches = [
+    # These patches are cherry-picked commits from master to build with -z,now
+    ./0001-rtld-improve-unexpected-dynamic-entry-logging.patch
+    ./0002-rtld-ignore-supported-dt_flags.patch
+  ];
+
+  mesonBuildType = "release";
+  mesonFlags = [
+    "-Ddefault_library=both"
+    "-Dlinux_kernel_headers=${linuxHeaders}/include"
+  ];
+
+  # Vendor-in required subprojects.
+  # Shims are not required when building with a linux-mlibc compiler, but we
+  # don't have one in nixpkgs yet and we need the shims to bootstrap mlibc.
+  # Alternatively, we can install headers only and bootstrap a linux-mlibc
+  # compiler with those headers, then compile with the linux-mlibc compiler.
+  preConfigure = ''
+    ln -sf ${cshim} $(pwd)/subprojects/cshim
+    ln -sf ${cxxshim} $(pwd)/subprojects/cxxshim
+    ln -sf ${frigg} $(pwd)/subprojects/frigg
+  '';
+
+  # This mlibc-gcc uses a specs file to wrap the host's one. It's a hack,
+  # we don't use it.
+  postInstall = ''
+    rm $out/bin/mlibc-gcc $out/lib/mlibc-gcc.specs
+  '';
+
+  # The dynamic loader should never have a RPATH entry, no idea what keeps
+  # adding it, but this hack should fix it.
+  postFixup = ''
+    patchelf --remove-rpath $out/lib/ld.so
+  '';
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  meta = with lib; {
+    description = "Portable C standard library";
+    platforms = [
+      # These are the only platforms supported by both mlibc and nixpkgs
+      "aarch64-linux"
+      "i686-linux"
+      "m68k-linux"
+      "riscv64-linux"
+      "x86_64-linux"
+    ];
+    license = [
+      licenses.bsd0 # cshim
+      licenses.mit # mlibc, cxxshim, frigg, parts of musl
+    ];
+    maintainers = [
+      maintainers.sanana
+    ];
+  };
+})

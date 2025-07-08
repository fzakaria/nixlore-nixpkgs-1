From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cdrtools: move to pkgs/by-name
Date: Tue, 08 Jul 2025 15:22:35 +0000
Message-ID: <423510.patch.30ff8c73202d@nixpkgs.nixlore.dev>
In-Reply-To: <423510@nixpkgs.nixlore.dev>
References: <423510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423510/commits/30ff8c73202dffcb8052e7e345c65eebf072e284
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cd/cdrtools/package.nix   | 75 ++++++++++++++++++++++++++
 pkgs/tools/cd-dvd/cdrtools/default.nix | 75 --------------------------
 pkgs/top-level/all-packages.nix        |  2 -
 3 files changed, 75 insertions(+), 77 deletions(-)
 create mode 100644 pkgs/by-name/cd/cdrtools/package.nix
 delete mode 100644 pkgs/tools/cd-dvd/cdrtools/default.nix

diff --git a/pkgs/by-name/cd/cdrtools/package.nix b/pkgs/by-name/cd/cdrtools/package.nix
new file mode 100644
index 000000000000..3f61dd45854d
--- /dev/null
+++ b/pkgs/by-name/cd/cdrtools/package.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  m4,
+  acl,
+  libcap,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "cdrtools";
+  version = "3.02a09";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/cdrtools/${pname}-${version}.tar.bz2";
+    sha256 = "10ayj48jax2pvsv6j5gybwfsx7b74zdjj84znwag7wwf8n7l6a5a";
+  };
+
+  nativeBuildInputs = [ m4 ];
+  buildInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [
+    acl
+    libcap
+  ];
+
+  env.NIX_CFLAGS_COMPILE = toString (
+    [
+      "-Wno-error=implicit-int"
+      "-Wno-error=implicit-function-declaration"
+    ]
+    # https://github.com/macports/macports-ports/commit/656932616eebe60f4e8cfd96d8268801dad8224d
+    ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+      "-DNO_SCANSTACK"
+    ]
+  );
+
+  postPatch = ''
+    sed "/\.mk3/d" -i libschily/Targets.man
+    substituteInPlace man/Makefile --replace "man4" ""
+    substituteInPlace RULES/rules.prg --replace "/bin/" ""
+
+    ln -sv i386-darwin-clang64.rul RULES/arm64-darwin-cc.rul
+    ln -sv i386-darwin-clang64.rul RULES/arm64-darwin-clang.rul
+    ln -sv i386-darwin-clang64.rul RULES/arm64-darwin-clang64.rul
+    ln -sv i586-linux-cc.rul RULES/riscv64-linux-cc.rul
+  '';
+
+  dontConfigure = true;
+
+  makeFlags = [
+    "GMAKE_NOWARN=true"
+    "INS_BASE=/"
+    "INS_RBASE=/"
+    "DESTDIR=${placeholder "out"}"
+  ];
+
+  enableParallelBuilding = false; # parallel building fails on some linux machines
+
+  hardeningDisable = lib.optional stdenv.hostPlatform.isMusl "fortify";
+
+  meta = with lib; {
+    homepage = "https://cdrtools.sourceforge.net/private/cdrecord.html";
+    description = "Highly portable CD/DVD/BluRay command line recording software";
+    license = with licenses; [
+      cddl
+      gpl2Plus
+      lgpl21
+    ];
+    maintainers = with maintainers; [ wegank ];
+    platforms = with platforms; linux ++ darwin;
+    # Licensing issues: This package contains code licensed under CDDL, GPL2
+    # and LGPL2. There is a debate regarding the legality of distributing this
+    # package in binary form.
+    hydraPlatforms = [ ];
+  };
+}
diff --git a/pkgs/tools/cd-dvd/cdrtools/default.nix b/pkgs/tools/cd-dvd/cdrtools/default.nix
deleted file mode 100644
index 3f61dd45854d..000000000000
--- a/pkgs/tools/cd-dvd/cdrtools/default.nix
+++ /dev/null
@@ -1,75 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  m4,
-  acl,
-  libcap,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "cdrtools";
-  version = "3.02a09";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/cdrtools/${pname}-${version}.tar.bz2";
-    sha256 = "10ayj48jax2pvsv6j5gybwfsx7b74zdjj84znwag7wwf8n7l6a5a";
-  };
-
-  nativeBuildInputs = [ m4 ];
-  buildInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [
-    acl
-    libcap
-  ];
-
-  env.NIX_CFLAGS_COMPILE = toString (
-    [
-      "-Wno-error=implicit-int"
-      "-Wno-error=implicit-function-declaration"
-    ]
-    # https://github.com/macports/macports-ports/commit/656932616eebe60f4e8cfd96d8268801dad8224d
-    ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
-      "-DNO_SCANSTACK"
-    ]
-  );
-
-  postPatch = ''
-    sed "/\.mk3/d" -i libschily/Targets.man
-    substituteInPlace man/Makefile --replace "man4" ""
-    substituteInPlace RULES/rules.prg --replace "/bin/" ""
-
-    ln -sv i386-darwin-clang64.rul RULES/arm64-darwin-cc.rul
-    ln -sv i386-darwin-clang64.rul RULES/arm64-darwin-clang.rul
-    ln -sv i386-darwin-clang64.rul RULES/arm64-darwin-clang64.rul
-    ln -sv i586-linux-cc.rul RULES/riscv64-linux-cc.rul
-  '';
-
-  dontConfigure = true;
-
-  makeFlags = [
-    "GMAKE_NOWARN=true"
-    "INS_BASE=/"
-    "INS_RBASE=/"
-    "DESTDIR=${placeholder "out"}"
-  ];
-
-  enableParallelBuilding = false; # parallel building fails on some linux machines
-
-  hardeningDisable = lib.optional stdenv.hostPlatform.isMusl "fortify";
-
-  meta = with lib; {
-    homepage = "https://cdrtools.sourceforge.net/private/cdrecord.html";
-    description = "Highly portable CD/DVD/BluRay command line recording software";
-    license = with licenses; [
-      cddl
-      gpl2Plus
-      lgpl21
-    ];
-    maintainers = with maintainers; [ wegank ];
-    platforms = with platforms; linux ++ darwin;
-    # Licensing issues: This package contains code licensed under CDDL, GPL2
-    # and LGPL2. There is a debate regarding the legality of distributing this
-    # package in binary form.
-    hydraPlatforms = [ ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e611c86f0fa4..758cf2852a15 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2485,8 +2485,6 @@ with pkgs;
 
   cdist = python3Packages.callPackage ../tools/admin/cdist { };
 
-  cdrtools = callPackage ../tools/cd-dvd/cdrtools { };
-
   cemu-ti = qt5.callPackage ../applications/science/math/cemu-ti { };
 
   libceph = ceph.lib;

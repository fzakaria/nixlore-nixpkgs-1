From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pdisk: Modernise
Date: Sun, 09 Mar 2025 17:42:13 +0000
Message-ID: <388480.patch.eeb00de3bb5e@nixpkgs.nixlore.dev>
In-Reply-To: <388480@nixpkgs.nixlore.dev>
References: <388480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388480/commits/eeb00de3bb5e510117da64e0fbbc2b93da0d3df7
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Switch to finalAttrs
- Don't use pname in src args
- src.rev -> src.tag
- Use --replace-fail
- Enable strictDeps
- Drop meta-wide "with lib"
- Add meta.mainProgram
- Migrate to pkgs/by-name
---
 pkgs/by-name/pd/pdisk/package.nix   | 92 ++++++++++++++++++++++++++++
 pkgs/tools/system/pdisk/default.nix | 95 -----------------------------
 pkgs/top-level/all-packages.nix     |  4 --
 3 files changed, 92 insertions(+), 99 deletions(-)
 create mode 100644 pkgs/by-name/pd/pdisk/package.nix
 delete mode 100644 pkgs/tools/system/pdisk/default.nix

diff --git a/pkgs/by-name/pd/pdisk/package.nix b/pkgs/by-name/pd/pdisk/package.nix
new file mode 100644
index 000000000000..faf97b83f5d0
--- /dev/null
+++ b/pkgs/by-name/pd/pdisk/package.nix
@@ -0,0 +1,92 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  fetchpatch,
+  installShellFiles,
+  libbsd,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pdisk";
+  version = "0.9";
+
+  src = fetchFromGitHub {
+    owner = "apple-oss-distributions";
+    repo = "pdisk";
+    tag = "pdisk-${lib.versions.minor finalAttrs.version}";
+    hash = "sha256-+gBgnk/1juEHE0nXaz7laUaH7sxrX5SzsLGr0PHsdHs=";
+  };
+
+  patches = [
+    # Fix makefile for Unix
+    (fetchpatch {
+      url = "https://aur.archlinux.org/cgit/aur.git/plain/makefile.patch?h=pdisk&id=39dc371712d2f7dbd38f6e8ddc6ba661faa1a7a9";
+      sha256 = "sha256-mLFclu8IlDN/gxNTI7Kei6ARketlAhJRu8ForFUzFU0=";
+    })
+    # Fix lseek usage in file_media.c
+    (fetchpatch {
+      url = "https://aur.archlinux.org/cgit/aur.git/plain/file_media.c.patch?h=pdisk&id=39dc371712d2f7dbd38f6e8ddc6ba661faa1a7a9";
+      sha256 = "sha256-CCq5fApwx6w1GKDrgP+0nUdQy/5z5ON7/fdp4M63nko=";
+    })
+    # Fix open_partition_map call in cvt_pt.c
+    (fetchpatch {
+      url = "https://aur.archlinux.org/cgit/aur.git/plain/cvt_pt.c.patch?h=pdisk&id=39dc371712d2f7dbd38f6e8ddc6ba661faa1a7a9";
+      sha256 = "sha256-jScPfzt9/fQHkf2MfHLvYsh/Rw2NZZXkzZiiVo8F5Mc=";
+    })
+    # Replace removed sys_nerr and sys_errlist with strerror
+    (fetchpatch {
+      url = "https://aur.archlinux.org/cgit/aur.git/plain/linux_strerror.patch?h=pdisk&id=d0c930ea8bcac008bbd0ade1811133a625caea54";
+      sha256 = "sha256-HGJIS+vTn6456KtaETutIgTPPBm2C9OHf1anG8yaJPo=";
+    })
+  ];
+
+  postPatch =
+    ''
+      substituteInPlace makefile \
+        --replace-fail 'cc' '${stdenv.cc.targetPrefix}cc'
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      substituteInPlace makefile \
+        --replace-fail '-lbsd' '-framework CoreFoundation -framework IOKit'
+    '';
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
+  buildInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [
+    libbsd
+  ];
+
+  env.NIX_CFLAGS_COMPILE = "-D_GNU_SOURCE";
+
+  enableParallelBuilding = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    for exe in pdisk cvt_pt; do
+      install -Dm755 -t $out/bin $exe
+    done
+
+    installManPage pdisk.8
+    install -Dm644 pdisk.html $out/share/doc/pdisk/pdisk.html
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Low-level Apple partition table editor for Linux, OSS Apple version";
+    homepage = "https://github.com/apple-oss-distributions/pdisk";
+    license = with lib.licenses; [
+      hpnd # original license statements seems to match this (in files that are shared with mac-fdisk)
+      apple-psl10 # new files
+    ];
+    mainProgram = "pdisk";
+    maintainers = with lib.maintainers; [ OPNA2608 ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/tools/system/pdisk/default.nix b/pkgs/tools/system/pdisk/default.nix
deleted file mode 100644
index 43e2ef61d70d..000000000000
--- a/pkgs/tools/system/pdisk/default.nix
+++ /dev/null
@@ -1,95 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  fetchpatch,
-  installShellFiles,
-  libbsd,
-  CoreFoundation,
-  IOKit,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "pdisk";
-  version = "0.9";
-
-  src = fetchFromGitHub {
-    owner = "apple-oss-distributions";
-    repo = pname;
-    rev = "${pname}-${lib.versions.minor version}";
-    hash = "sha256-+gBgnk/1juEHE0nXaz7laUaH7sxrX5SzsLGr0PHsdHs=";
-  };
-
-  patches = [
-    # Fix makefile for Unix
-    (fetchpatch {
-      url = "https://aur.archlinux.org/cgit/aur.git/plain/makefile.patch?h=pdisk&id=39dc371712d2f7dbd38f6e8ddc6ba661faa1a7a9";
-      sha256 = "sha256-mLFclu8IlDN/gxNTI7Kei6ARketlAhJRu8ForFUzFU0=";
-    })
-    # Fix lseek usage in file_media.c
-    (fetchpatch {
-      url = "https://aur.archlinux.org/cgit/aur.git/plain/file_media.c.patch?h=pdisk&id=39dc371712d2f7dbd38f6e8ddc6ba661faa1a7a9";
-      sha256 = "sha256-CCq5fApwx6w1GKDrgP+0nUdQy/5z5ON7/fdp4M63nko=";
-    })
-    # Fix open_partition_map call in cvt_pt.c
-    (fetchpatch {
-      url = "https://aur.archlinux.org/cgit/aur.git/plain/cvt_pt.c.patch?h=pdisk&id=39dc371712d2f7dbd38f6e8ddc6ba661faa1a7a9";
-      sha256 = "sha256-jScPfzt9/fQHkf2MfHLvYsh/Rw2NZZXkzZiiVo8F5Mc=";
-    })
-    # Replace removed sys_nerr and sys_errlist with strerror
-    (fetchpatch {
-      url = "https://aur.archlinux.org/cgit/aur.git/plain/linux_strerror.patch?h=pdisk&id=d0c930ea8bcac008bbd0ade1811133a625caea54";
-      sha256 = "sha256-HGJIS+vTn6456KtaETutIgTPPBm2C9OHf1anG8yaJPo=";
-    })
-  ];
-
-  postPatch =
-    ''
-      substituteInPlace makefile \
-        --replace 'cc' '${stdenv.cc.targetPrefix}cc'
-    ''
-    + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      substituteInPlace makefile \
-        --replace '-lbsd' '-framework CoreFoundation -framework IOKit'
-    '';
-
-  nativeBuildInputs = [
-    installShellFiles
-  ];
-
-  buildInputs =
-    lib.optionals (!stdenv.hostPlatform.isDarwin) [
-      libbsd
-    ]
-    ++ lib.optionals (stdenv.hostPlatform.isDarwin) [
-      CoreFoundation
-      IOKit
-    ];
-
-  env.NIX_CFLAGS_COMPILE = "-D_GNU_SOURCE";
-
-  enableParallelBuilding = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm755 cvt_pt $out/bin/cvt_pt
-    install -Dm755 pdisk $out/bin/pdisk
-
-    installManPage pdisk.8
-    install -Dm644 pdisk.html $out/share/doc/pdisk/pdisk.html
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "Low-level Apple partition table editor for Linux, OSS Apple version";
-    homepage = "https://github.com/apple-oss-distributions/pdisk";
-    license = with licenses; [
-      hpnd # original license statements seems to match this (in files that are shared with mac-fdisk)
-      apple-psl10 # new files
-    ];
-    maintainers = with maintainers; [ OPNA2608 ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 94c4bb31d57c..b45ebfd14f5f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3574,10 +3574,6 @@ with pkgs;
 
   gzip = callPackage ../tools/compression/gzip { };
 
-  pdisk = callPackage ../tools/system/pdisk {
-    inherit (darwin.apple_sdk.frameworks) CoreFoundation IOKit;
-  };
-
   plplot = callPackage ../development/libraries/plplot {
     inherit (darwin.apple_sdk.frameworks) Cocoa;
   };

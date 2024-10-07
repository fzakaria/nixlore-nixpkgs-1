From: "Steven Keuchel" <steven.keuchel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] mtdutils: migrate to by-name
Date: Mon, 07 Oct 2024 03:37:01 +0000
Message-ID: <347005.patch.10b278c83ada@nixpkgs.nixlore.dev>
In-Reply-To: <347005@nixpkgs.nixlore.dev>
References: <347005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347005/commits/10b278c83adaf3362f73d1f438b35206d836001d
X-GitHub-Login: skeuchel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mt/mtdutils/package.nix        | 67 +++++++++++++++++++++
 pkgs/tools/filesystems/mtdutils/default.nix | 67 ---------------------
 pkgs/top-level/all-packages.nix             |  2 -
 3 files changed, 67 insertions(+), 69 deletions(-)
 create mode 100644 pkgs/by-name/mt/mtdutils/package.nix
 delete mode 100644 pkgs/tools/filesystems/mtdutils/default.nix

diff --git a/pkgs/by-name/mt/mtdutils/package.nix b/pkgs/by-name/mt/mtdutils/package.nix
new file mode 100644
index 000000000000..c2ceaf80b911
--- /dev/null
+++ b/pkgs/by-name/mt/mtdutils/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  stdenv,
+  fetchgit,
+  autoreconfHook,
+  pkg-config,
+  cmocka,
+  acl,
+  libuuid,
+  lzo,
+  zlib,
+  zstd,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "mtd-utils";
+  version = "2.2.0";
+
+  src = fetchgit {
+    url = "git://git.infradead.org/mtd-utils.git";
+    rev = "v${version}";
+    hash = "sha256-uYXzZnVL5PkyDAntH8YsocwmQ8tf1f0Vl78SdE2B+Oc=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ] ++ lib.optional doCheck cmocka;
+  buildInputs = [
+    acl
+    libuuid
+    lzo
+    zlib
+    zstd
+  ];
+
+  enableParallelBuilding = true;
+
+  configureFlags = [
+    (lib.enableFeature doCheck "unit-tests")
+    (lib.enableFeature doCheck "tests")
+  ];
+
+  makeFlags = [ "AR:=$(AR)" ];
+
+  doCheck = stdenv.hostPlatform == stdenv.buildPlatform;
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  postInstall = ''
+    mkdir -p $dev/lib
+    mv *.a $dev/lib/
+    mv include $dev/
+  '';
+
+  meta = with lib; {
+    description = "Tools for MTD filesystems";
+    downloadPage = "https://git.infradead.org/mtd-utils.git";
+    license = licenses.gpl2Plus;
+    homepage = "http://www.linux-mtd.infradead.org/";
+    maintainers = with lib.maintainers; [ skeuchel ];
+    platforms = with platforms; linux;
+  };
+}
diff --git a/pkgs/tools/filesystems/mtdutils/default.nix b/pkgs/tools/filesystems/mtdutils/default.nix
deleted file mode 100644
index c2ceaf80b911..000000000000
--- a/pkgs/tools/filesystems/mtdutils/default.nix
+++ /dev/null
@@ -1,67 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchgit,
-  autoreconfHook,
-  pkg-config,
-  cmocka,
-  acl,
-  libuuid,
-  lzo,
-  zlib,
-  zstd,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "mtd-utils";
-  version = "2.2.0";
-
-  src = fetchgit {
-    url = "git://git.infradead.org/mtd-utils.git";
-    rev = "v${version}";
-    hash = "sha256-uYXzZnVL5PkyDAntH8YsocwmQ8tf1f0Vl78SdE2B+Oc=";
-  };
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-  ] ++ lib.optional doCheck cmocka;
-  buildInputs = [
-    acl
-    libuuid
-    lzo
-    zlib
-    zstd
-  ];
-
-  enableParallelBuilding = true;
-
-  configureFlags = [
-    (lib.enableFeature doCheck "unit-tests")
-    (lib.enableFeature doCheck "tests")
-  ];
-
-  makeFlags = [ "AR:=$(AR)" ];
-
-  doCheck = stdenv.hostPlatform == stdenv.buildPlatform;
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  postInstall = ''
-    mkdir -p $dev/lib
-    mv *.a $dev/lib/
-    mv include $dev/
-  '';
-
-  meta = with lib; {
-    description = "Tools for MTD filesystems";
-    downloadPage = "https://git.infradead.org/mtd-utils.git";
-    license = licenses.gpl2Plus;
-    homepage = "http://www.linux-mtd.infradead.org/";
-    maintainers = with lib.maintainers; [ skeuchel ];
-    platforms = with platforms; linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5542da6fbc4f..d21ed160e420 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10185,8 +10185,6 @@ with pkgs;
 
   ms-sys = callPackage ../tools/misc/ms-sys { };
 
-  mtdutils = callPackage ../tools/filesystems/mtdutils { };
-
   mtools = callPackage ../tools/filesystems/mtools { };
 
   mtr = callPackage ../tools/networking/mtr { };

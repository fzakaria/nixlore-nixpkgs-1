From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dar: Migrate to by-name
Date: Tue, 08 Apr 2025 15:04:39 +0000
Message-ID: <397125.patch.314828812159@nixpkgs.nixlore.dev>
In-Reply-To: <397125@nixpkgs.nixlore.dev>
References: <397125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397125/commits/31482881215948f0ac9bc0a3ac44f28dcde31928
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dar/package.nix   | 84 +++++++++++++++++++++++++++++
 pkgs/tools/backup/dar/default.nix | 88 -------------------------------
 pkgs/top-level/all-packages.nix   |  4 --
 3 files changed, 84 insertions(+), 92 deletions(-)
 create mode 100644 pkgs/by-name/da/dar/package.nix
 delete mode 100644 pkgs/tools/backup/dar/default.nix

diff --git a/pkgs/by-name/da/dar/package.nix b/pkgs/by-name/da/dar/package.nix
new file mode 100644
index 000000000000..3c31e3e19999
--- /dev/null
+++ b/pkgs/by-name/da/dar/package.nix
@@ -0,0 +1,84 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+  which,
+  attr,
+  e2fsprogs,
+  curl,
+  libargon2,
+  librsync,
+  libthreadar,
+  gpgme,
+  libgcrypt,
+  openssl,
+  bzip2,
+  lz4,
+  lzo,
+  xz,
+  zlib,
+  zstd,
+}:
+
+stdenv.mkDerivation rec {
+  version = "2.7.17";
+  pname = "dar";
+
+  src = fetchzip {
+    url = "mirror://sourceforge/dar/${pname}-${version}.tar.gz";
+    sha256 = "sha256-mX99mMiYJ3EDhb96fEMR/E5rnhLe1Ds/21o4EhOVgVo=";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  nativeBuildInputs = [ which ];
+
+  buildInputs =
+    [
+      curl
+      librsync
+      libthreadar
+      gpgme
+      libargon2
+      libgcrypt
+      openssl
+      bzip2
+      lz4
+      lzo
+      xz
+      zlib
+      zstd
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      attr
+      e2fsprogs
+    ];
+
+  configureFlags = [
+    "--disable-birthtime"
+    "--disable-upx"
+    "--disable-dar-static"
+    "--disable-build-html"
+    "--enable-threadar"
+  ];
+
+  hardeningDisable = [ "format" ];
+
+  enableParallelBuilding = true;
+
+  postInstall = ''
+    # Disable html help
+    rm -r "$out"/share/dar
+  '';
+
+  meta = with lib; {
+    homepage = "http://dar.linux.free.fr";
+    description = "Disk ARchiver, allows backing up files into indexed archives";
+    maintainers = with maintainers; [ izorkin ];
+    license = licenses.gpl2Only;
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/tools/backup/dar/default.nix b/pkgs/tools/backup/dar/default.nix
deleted file mode 100644
index 48e82ee8d244..000000000000
--- a/pkgs/tools/backup/dar/default.nix
+++ /dev/null
@@ -1,88 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchzip,
-  which,
-  attr,
-  e2fsprogs,
-  curl,
-  libargon2,
-  librsync,
-  libthreadar,
-  gpgme,
-  libgcrypt,
-  openssl,
-  bzip2,
-  lz4,
-  lzo,
-  xz,
-  zlib,
-  zstd,
-  CoreFoundation,
-}:
-
-stdenv.mkDerivation rec {
-  version = "2.7.17";
-  pname = "dar";
-
-  src = fetchzip {
-    url = "mirror://sourceforge/dar/${pname}-${version}.tar.gz";
-    sha256 = "sha256-mX99mMiYJ3EDhb96fEMR/E5rnhLe1Ds/21o4EhOVgVo=";
-  };
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  nativeBuildInputs = [ which ];
-
-  buildInputs =
-    [
-      curl
-      librsync
-      libthreadar
-      gpgme
-      libargon2
-      libgcrypt
-      openssl
-      bzip2
-      lz4
-      lzo
-      xz
-      zlib
-      zstd
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      attr
-      e2fsprogs
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      CoreFoundation
-    ];
-
-  configureFlags = [
-    "--disable-birthtime"
-    "--disable-upx"
-    "--disable-dar-static"
-    "--disable-build-html"
-    "--enable-threadar"
-  ];
-
-  hardeningDisable = [ "format" ];
-
-  enableParallelBuilding = true;
-
-  postInstall = ''
-    # Disable html help
-    rm -r "$out"/share/dar
-  '';
-
-  meta = with lib; {
-    homepage = "http://dar.linux.free.fr";
-    description = "Disk ARchiver, allows backing up files into indexed archives";
-    maintainers = with maintainers; [ izorkin ];
-    license = licenses.gpl2Only;
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f113b9da842e..d10762b3ebbd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3175,10 +3175,6 @@ with pkgs;
 
   danger-gitlab = callPackage ../applications/version-management/danger-gitlab { };
 
-  dar = callPackage ../tools/backup/dar {
-    inherit (darwin.apple_sdk.frameworks) CoreFoundation;
-  };
-
   dconf2nix = callPackage ../development/tools/haskell/dconf2nix { };
 
   devilspie2 = callPackage ../applications/misc/devilspie2 {

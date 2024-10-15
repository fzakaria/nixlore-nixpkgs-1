From: "NotAShelf" <raf@notashelf.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pappl: migrate to by-name
Date: Tue, 15 Oct 2024 22:49:32 +0000
Message-ID: <348908.patch.4e8643ac1580@nixpkgs.nixlore.dev>
In-Reply-To: <348908@nixpkgs.nixlore.dev>
References: <348908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348908/commits/4e8643ac1580f3ce6920233581454716fc30a365
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/printing/pappl/default.nix | 74 --------------------
 pkgs/by-name/pa/pappl/package.nix            | 74 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 -
 3 files changed, 74 insertions(+), 76 deletions(-)
 delete mode 100644 pkgs/applications/printing/pappl/default.nix
 create mode 100644 pkgs/by-name/pa/pappl/package.nix

diff --git a/pkgs/applications/printing/pappl/default.nix b/pkgs/applications/printing/pappl/default.nix
deleted file mode 100644
index 54343e4e08c3..000000000000
--- a/pkgs/applications/printing/pappl/default.nix
+++ /dev/null
@@ -1,74 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  avahi,
-  cups,
-  gnutls,
-  libjpeg,
-  libpng,
-  libusb1,
-  pkg-config,
-  withPAMSupport ? true,
-  pam,
-  zlib,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "pappl";
-  version = "1.4.7";
-
-  src = fetchFromGitHub {
-    owner = "michaelrsweet";
-    repo = "pappl";
-    rev = "refs/tagsv${version}";
-    hash = "sha256-Npry3H+QbAH19hoqAZuOwjpZwCPhOLewD8uKZlo4gdQ=";
-  };
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  nativeBuildInputs = [
-    pkg-config
-  ];
-
-  buildInputs =
-    [
-      cups
-      libjpeg
-      libpng
-      libusb1
-      zlib
-    ]
-    ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
-      # upstream mentions these are not needed for Mac
-      # see: https://github.com/michaelrsweet/pappl#requirements
-      avahi
-      gnutls
-    ]
-    ++ lib.optionals withPAMSupport [
-      pam
-    ];
-
-  # testing requires some networking
-  # doCheck = true;
-
-  doInstallCheck = true;
-  installCheckPhase = ''
-    $out/bin/pappl-makeresheader --help
-  '';
-
-  enableParallelBuilding = true;
-
-  meta = {
-    description = "C-based framework/library for developing CUPS Printer Applications";
-    changelog = "https://github.com/michaelrsweet/pappl/blob/v${version}/CHANGES.md";
-    mainProgram = "pappl-makeresheader";
-    homepage = "https://github.com/michaelrsweet/pappl";
-    license = lib.licenses.asl20;
-    platforms = lib.platforms.linux; # should also work for darwin, but requires additional work
-    maintainers = [ lib.maintainers.NotAShelf ];
-  };
-}
diff --git a/pkgs/by-name/pa/pappl/package.nix b/pkgs/by-name/pa/pappl/package.nix
new file mode 100644
index 000000000000..2e9ecc8150ca
--- /dev/null
+++ b/pkgs/by-name/pa/pappl/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  avahi,
+  cups,
+  gnutls,
+  libjpeg,
+  libpng,
+  libusb1,
+  pkg-config,
+  withPAMSupport ? true,
+  pam,
+  zlib,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "pappl";
+  version = "1.4.7";
+
+  src = fetchFromGitHub {
+    owner = "michaelrsweet";
+    repo = "pappl";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-Npry3H+QbAH19hoqAZuOwjpZwCPhOLewD8uKZlo4gdQ=";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs =
+    [
+      cups
+      libjpeg
+      libpng
+      libusb1
+      zlib
+    ]
+    ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+      # upstream mentions these are not needed for Mac
+      # see: https://github.com/michaelrsweet/pappl#requirements
+      avahi
+      gnutls
+    ]
+    ++ lib.optionals withPAMSupport [
+      pam
+    ];
+
+  # testing requires some networking
+  # doCheck = true;
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    $out/bin/pappl-makeresheader --help
+  '';
+
+  enableParallelBuilding = true;
+
+  meta = {
+    description = "C-based framework/library for developing CUPS Printer Applications";
+    changelog = "https://github.com/michaelrsweet/pappl/blob/v${version}/CHANGES.md";
+    mainProgram = "pappl-makeresheader";
+    homepage = "https://github.com/michaelrsweet/pappl";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.linux; # should also work for darwin, but requires additional work
+    maintainers = [ lib.maintainers.NotAShelf ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d60050bd692d..ffc3a33f7a81 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10962,8 +10962,6 @@ with pkgs;
 
   papertrail = callPackage ../tools/text/papertrail { };
 
-  pappl = callPackage ../applications/printing/pappl { };
-
   par2cmdline = callPackage ../tools/networking/par2cmdline { };
 
   parallel = callPackage ../tools/misc/parallel { };

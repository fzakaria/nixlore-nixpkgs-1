From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libfreefare: move to by-name
Date: Sun, 05 Jan 2025 13:04:02 +0000
Message-ID: <371124.patch.cea2d5618dc3@nixpkgs.nixlore.dev>
In-Reply-To: <371124@nixpkgs.nixlore.dev>
References: <371124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371124/commits/cea2d5618dc316f9d1fa9f0b6efcbd05c98bb103
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libfreefare/package.nix       | 43 ++++++++++++++++++
 .../libraries/libfreefare/default.nix         | 45 -------------------
 pkgs/top-level/all-packages.nix               |  5 ---
 3 files changed, 43 insertions(+), 50 deletions(-)
 create mode 100644 pkgs/by-name/li/libfreefare/package.nix
 delete mode 100644 pkgs/development/libraries/libfreefare/default.nix

diff --git a/pkgs/by-name/li/libfreefare/package.nix b/pkgs/by-name/li/libfreefare/package.nix
new file mode 100644
index 000000000000..adebc1934bb3
--- /dev/null
+++ b/pkgs/by-name/li/libfreefare/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoreconfHook,
+  pkg-config,
+  libnfc,
+  openssl,
+  darwin,
+}:
+
+stdenv.mkDerivation {
+  pname = "libfreefare";
+  version = "0.4.0";
+
+  src = fetchurl {
+    url = "https://storage.googleapis.com/google-code-archive-downloads/v2/code.google.com/libfreefare/libfreefare-0.4.0.tar.bz2";
+    hash = "sha256-v6MdFKmaEkf17UkZXWNz3lEuPrdb8WJ2WLQM9/h2vGQ=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+  buildInputs =
+    [
+      libnfc
+      openssl
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      darwin.libobjc
+      darwin.apple_sdk.frameworks.IOKit
+      darwin.apple_sdk.frameworks.Security
+    ];
+
+  meta = {
+    description = "Libfreefare project aims to provide a convenient API for MIFARE card manipulations";
+    license = lib.licenses.lgpl3;
+    homepage = "https://github.com/nfc-tools/libfreefare";
+    maintainers = with lib.maintainers; [ bobvanderlinden ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/development/libraries/libfreefare/default.nix b/pkgs/development/libraries/libfreefare/default.nix
deleted file mode 100644
index 3bbfb5f6834f..000000000000
--- a/pkgs/development/libraries/libfreefare/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  autoreconfHook,
-  pkg-config,
-  libnfc,
-  openssl,
-  libobjc ? null,
-  IOKit,
-  Security,
-}:
-
-stdenv.mkDerivation {
-  pname = "libfreefare";
-  version = "0.4.0";
-
-  src = fetchurl {
-    url = "https://storage.googleapis.com/google-code-archive-downloads/v2/code.google.com/libfreefare/libfreefare-0.4.0.tar.bz2";
-    sha256 = "0r5wfvwgf35lb1v65wavnwz2wlfyfdims6a9xpslf4lsm4a1v8xz";
-  };
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-  ];
-  buildInputs =
-    [
-      libnfc
-      openssl
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      libobjc
-      IOKit
-      Security
-    ];
-
-  meta = with lib; {
-    description = "Libfreefare project aims to provide a convenient API for MIFARE card manipulations";
-    license = licenses.lgpl3;
-    homepage = "https://github.com/nfc-tools/libfreefare";
-    maintainers = with maintainers; [ bobvanderlinden ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e9c20f5904ff..496be821c832 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9657,11 +9657,6 @@ with pkgs;
     doCheck = false;
   };
 
-  libfreefare = callPackage ../development/libraries/libfreefare {
-    inherit (darwin.apple_sdk.frameworks) IOKit Security;
-    inherit (darwin) libobjc;
-  };
-
   libftdi = callPackage ../development/libraries/libftdi {
     inherit (darwin) libobjc;
     inherit (darwin.apple_sdk.frameworks) IOKit Security;

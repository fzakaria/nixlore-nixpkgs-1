From: "Ali Rizvi" <perm-iterate-0b@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] libimobiledevice: 1.3.0-unstable-2024-05-20 -> 1.3.0-unstable-2024-09-16
Date: Thu, 19 Sep 2024 05:10:41 +0000
Message-ID: <342961.patch.cd242e87370d@nixpkgs.nixlore.dev>
In-Reply-To: <342961@nixpkgs.nixlore.dev>
References: <342961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342961/commits/cd242e87370dabfdfe89028f9b9cd67864004bb2
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libimobiledevice/default.nix    | 110 +++++++++---------
 1 file changed, 56 insertions(+), 54 deletions(-)

diff --git a/pkgs/development/libraries/libimobiledevice/default.nix b/pkgs/development/libraries/libimobiledevice/default.nix
index 88b9391d4bdb..48037e79d013 100644
--- a/pkgs/development/libraries/libimobiledevice/default.nix
+++ b/pkgs/development/libraries/libimobiledevice/default.nix
@@ -1,70 +1,66 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, fetchpatch
-, autoreconfHook
-, pkg-config
-, openssl
-, libgcrypt
-, libplist
-, libtasn1
-, libusbmuxd
-, libimobiledevice-glue
-, SystemConfiguration
-, CoreFoundation
-, unstableGitUpdater
-}:
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  unstableGitUpdater,
+
+  autoreconfHook,
+  pkg-config,
+
+  libgcrypt,
+  libimobiledevice-glue,
+  libplist,
+  libtasn1,
+  libtatsu,
+  libusbmuxd,
+  openssl,
 
-stdenv.mkDerivation rec {
+  CoreFoundation,
+  SystemConfiguration,
+}:
+stdenv.mkDerivation (finalAttrs: {
   pname = "libimobiledevice";
-  version = "1.3.0-unstable-2024-05-20";
+  version = "1.3.0-unstable-2024-09-16";
 
   src = fetchFromGitHub {
     owner = "libimobiledevice";
-    repo = pname;
-    rev = "9ccc52222c287b35e41625cc282fb882544676c6";
-    hash = "sha256-pNvtDGUlifp10V59Kah4q87TvLrcptrCJURHo+Y+hs4=";
+    repo = "libimobiledevice";
+    rev = "ed9703db1ee6d54e3801b618cee9524563d709e1";
+    hash = "sha256-fdUcEdqrZkiX1QEr9KdKAMJPzpJuboRRpXaQ3vYwspw=";
   };
 
-  patches = [
-    # Fix gcc-14 and clang-16 build:
-    #   https://github.com/libimobiledevice/libimobiledevice/pull/1569
-    (fetchpatch {
-      name = "fime.h.patch";
-      url = "https://github.com/libimobiledevice/libimobiledevice/commit/92256c2ae2422dac45d8648a63517598bdd89883.patch";
-      hash = "sha256-sB+wEFuXFoQnuf7ntWfvYuCgWfYbmlPL7EjW0L0F74o=";
-    })
+  enableParallelBuilding = true;
+  outputs = [
+    "out"
+    "dev"
   ];
-
-  preAutoreconf = ''
-    export RELEASE_VERSION=${version}
-  '';
-
-  configureFlags = [ "--without-cython" ];
+  passthru.updateScript = unstableGitUpdater { };
 
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
   ];
 
-  propagatedBuildInputs = [
-    openssl
-    libgcrypt
-    libplist
-    libtasn1
-    libusbmuxd
-    libimobiledevice-glue
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    SystemConfiguration
-    CoreFoundation
-  ];
-
+  propagatedBuildInputs =
+    [
+      libgcrypt
+      libimobiledevice-glue
+      libplist
+      libtasn1
+      libtatsu
+      libusbmuxd
+      openssl
+    ]
+    ++ lib.optionals stdenv.isDarwin [
+      CoreFoundation
+      SystemConfiguration
+    ];
 
-  outputs = [ "out" "dev" ];
-
-  enableParallelBuilding = true;
+  configureFlags = [ "--without-cython" ];
 
-  passthru.updateScript = unstableGitUpdater { };
+  preAutoreconf = ''
+    export RELEASE_VERSION=${finalAttrs.version}
+  '';
 
   meta = with lib; {
     homepage = "https://github.com/libimobiledevice/libimobiledevice";
@@ -81,8 +77,14 @@ stdenv.mkDerivation rec {
       development since August 2007 with the goal to bring support for these
       devices to the Linux Desktop.
     '';
-    license = licenses.lgpl21Plus;
+    license = with licenses; [
+      gpl2Only
+      lgpl21Only
+    ];
     platforms = platforms.unix;
-    maintainers = with maintainers; [ RossComputerGuy ];
+    maintainers = with maintainers; [
+      RossComputerGuy
+      frontear
+    ];
   };
-}
+})

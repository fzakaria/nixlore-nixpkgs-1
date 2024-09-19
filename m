From: "Ali Rizvi" <perm-iterate-0b@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] libplist: move to pkgs/by-name
Date: Thu, 19 Sep 2024 05:10:44 +0000
Message-ID: <342961.patch.3869ed67a5d9@nixpkgs.nixlore.dev>
In-Reply-To: <342961@nixpkgs.nixlore.dev>
References: <342961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342961/commits/3869ed67a5d98a78786e4392122c659f191b1b48
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libplist/package.nix          | 68 +++++++++++++++++++
 .../libraries/libplist/default.nix            | 68 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 68 insertions(+), 70 deletions(-)
 create mode 100644 pkgs/by-name/li/libplist/package.nix
 delete mode 100644 pkgs/development/libraries/libplist/default.nix

diff --git a/pkgs/by-name/li/libplist/package.nix b/pkgs/by-name/li/libplist/package.nix
new file mode 100644
index 000000000000..983504bcc10c
--- /dev/null
+++ b/pkgs/by-name/li/libplist/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  unstableGitUpdater,
+
+  autoreconfHook,
+  pkg-config,
+
+  python3,
+  enablePython ? false,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libplist";
+  version = "2.6.0-unstable-2024-05-19";
+
+  src = fetchFromGitHub {
+    owner = "libimobiledevice";
+    repo = "libplist";
+    rev = "e8791e2d8b1d1672439b78d31271a8cf74d6a16d";
+    hash = "sha256-sKLFfv+B5UuYjMxG8a6GbP6BvohkhkqjS5+RBncHvxI=";
+  };
+
+  outputs = [
+    "bin"
+    "dev"
+    "out"
+  ] ++ lib.optional enablePython "py";
+  passthru.updateScript = unstableGitUpdater { };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+
+  buildInputs = lib.optionals enablePython [
+    python3
+    python3.pkgs.cython
+  ];
+
+  configureFlags =
+    [
+      "--enable-debug"
+    ]
+    ++ lib.optionals (!enablePython) [
+      "--without-cython"
+    ];
+
+  preAutoreconf = ''
+    export RELEASE_VERSION=${finalAttrs.version}
+  '';
+
+  postFixup = lib.optionalString enablePython ''
+    moveToOutput "lib/${python3.libPrefix}" "$py"
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/libimobiledevice/libplist";
+    description = "Library to handle Apple Property List format in binary or XML";
+    license = with licenses; [
+      gpl2Only
+      lgpl21Only
+    ];
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ frontear ];
+    mainProgram = "plistutil";
+  };
+})
diff --git a/pkgs/development/libraries/libplist/default.nix b/pkgs/development/libraries/libplist/default.nix
deleted file mode 100644
index 983504bcc10c..000000000000
--- a/pkgs/development/libraries/libplist/default.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  unstableGitUpdater,
-
-  autoreconfHook,
-  pkg-config,
-
-  python3,
-  enablePython ? false,
-}:
-stdenv.mkDerivation (finalAttrs: {
-  pname = "libplist";
-  version = "2.6.0-unstable-2024-05-19";
-
-  src = fetchFromGitHub {
-    owner = "libimobiledevice";
-    repo = "libplist";
-    rev = "e8791e2d8b1d1672439b78d31271a8cf74d6a16d";
-    hash = "sha256-sKLFfv+B5UuYjMxG8a6GbP6BvohkhkqjS5+RBncHvxI=";
-  };
-
-  outputs = [
-    "bin"
-    "dev"
-    "out"
-  ] ++ lib.optional enablePython "py";
-  passthru.updateScript = unstableGitUpdater { };
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-  ];
-
-  buildInputs = lib.optionals enablePython [
-    python3
-    python3.pkgs.cython
-  ];
-
-  configureFlags =
-    [
-      "--enable-debug"
-    ]
-    ++ lib.optionals (!enablePython) [
-      "--without-cython"
-    ];
-
-  preAutoreconf = ''
-    export RELEASE_VERSION=${finalAttrs.version}
-  '';
-
-  postFixup = lib.optionalString enablePython ''
-    moveToOutput "lib/${python3.libPrefix}" "$py"
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/libimobiledevice/libplist";
-    description = "Library to handle Apple Property List format in binary or XML";
-    license = with licenses; [
-      gpl2Only
-      lgpl21Only
-    ];
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ frontear ];
-    mainProgram = "plistutil";
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 746ce96ab9c4..f084616401bd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21132,8 +21132,6 @@ with pkgs;
 
   liboping = callPackage ../development/libraries/liboping { };
 
-  libplist = callPackage ../development/libraries/libplist { };
-
   libqtdbusmock = libsForQt5.callPackage ../development/libraries/libqtdbusmock {
     inherit (lomiri) cmake-extras;
   };

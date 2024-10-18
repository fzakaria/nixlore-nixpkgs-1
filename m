From: "Ali Rizvi" <perm-iterate-0b@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] ifuse: move to pkgs/by-name
Date: Fri, 18 Oct 2024 16:05:25 +0000
Message-ID: <349567.patch.8de76d82c960@nixpkgs.nixlore.dev>
In-Reply-To: <349567@nixpkgs.nixlore.dev>
References: <349567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349567/commits/8de76d82c960d222aae5e0242b083d6743d7ef27
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/if/ifuse/package.nix        | 52 ++++++++++++++++++++++++
 pkgs/tools/filesystems/ifuse/default.nix | 52 ------------------------
 pkgs/top-level/all-packages.nix          |  1 -
 3 files changed, 52 insertions(+), 53 deletions(-)
 create mode 100644 pkgs/by-name/if/ifuse/package.nix
 delete mode 100644 pkgs/tools/filesystems/ifuse/default.nix

diff --git a/pkgs/by-name/if/ifuse/package.nix b/pkgs/by-name/if/ifuse/package.nix
new file mode 100644
index 000000000000..0540ca47d233
--- /dev/null
+++ b/pkgs/by-name/if/ifuse/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  unstableGitUpdater,
+
+  autoreconfHook,
+  pkg-config,
+
+  fuse,
+  libimobiledevice,
+  usbmuxd,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ifuse";
+  version = "1.1.4-unstable-2023-01-06";
+
+  src = fetchFromGitHub {
+    owner = "libimobiledevice";
+    repo = "ifuse";
+    rev = "814a0e38050850937debd697fcfe6eca3de1b66f";
+    hash = "sha256-bjd/47hzveEJIbuT/C8h+uzGFbXLHupEV/OOOAdNlsc=";
+  };
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+
+  buildInputs = [
+    fuse
+    libimobiledevice
+    usbmuxd
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/libimobiledevice/ifuse";
+    description = "Fuse filesystem implementation to access the contents of iOS devices";
+    longDescription = ''
+      Mount directories of an iOS device locally using fuse. By default the media
+      directory is mounted, options allow to also mount the sandbox container of an
+      app, an app's documents folder or even the root filesystem on jailbroken
+      devices.
+    '';
+    license = licenses.lgpl21Only;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ frontear ];
+    mainProgram = "ifuse";
+  };
+})
diff --git a/pkgs/tools/filesystems/ifuse/default.nix b/pkgs/tools/filesystems/ifuse/default.nix
deleted file mode 100644
index 0540ca47d233..000000000000
--- a/pkgs/tools/filesystems/ifuse/default.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  unstableGitUpdater,
-
-  autoreconfHook,
-  pkg-config,
-
-  fuse,
-  libimobiledevice,
-  usbmuxd,
-}:
-stdenv.mkDerivation (finalAttrs: {
-  pname = "ifuse";
-  version = "1.1.4-unstable-2023-01-06";
-
-  src = fetchFromGitHub {
-    owner = "libimobiledevice";
-    repo = "ifuse";
-    rev = "814a0e38050850937debd697fcfe6eca3de1b66f";
-    hash = "sha256-bjd/47hzveEJIbuT/C8h+uzGFbXLHupEV/OOOAdNlsc=";
-  };
-
-  passthru.updateScript = unstableGitUpdater { };
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-  ];
-
-  buildInputs = [
-    fuse
-    libimobiledevice
-    usbmuxd
-  ];
-
-  meta = with lib; {
-    homepage = "https://github.com/libimobiledevice/ifuse";
-    description = "Fuse filesystem implementation to access the contents of iOS devices";
-    longDescription = ''
-      Mount directories of an iOS device locally using fuse. By default the media
-      directory is mounted, options allow to also mount the sandbox container of an
-      app, an app's documents folder or even the root filesystem on jailbroken
-      devices.
-    '';
-    license = licenses.lgpl21Only;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ frontear ];
-    mainProgram = "ifuse";
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 33fd28ff8fc0..57576e8fbb20 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8591,7 +8591,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
-  ifuse = callPackage ../tools/filesystems/ifuse { };
   ideviceinstaller = callPackage ../tools/misc/ideviceinstaller { };
   idevicerestore = callPackage ../tools/misc/idevicerestore { };
 

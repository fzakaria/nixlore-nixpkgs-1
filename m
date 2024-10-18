From: "Ali Rizvi" <perm-iterate-0b@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] ideviceinstaller: move to pkgs/by-name
Date: Fri, 18 Oct 2024 16:05:27 +0000
Message-ID: <349567.patch.1e713bc30e3d@nixpkgs.nixlore.dev>
In-Reply-To: <349567@nixpkgs.nixlore.dev>
References: <349567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349567/commits/1e713bc30e3d7fea46af2e277bd60f714e8a8ef7
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/id/ideviceinstaller/package.nix | 63 ++++++++++++++++++++
 pkgs/tools/misc/ideviceinstaller/default.nix | 63 --------------------
 pkgs/top-level/all-packages.nix              |  1 -
 3 files changed, 63 insertions(+), 64 deletions(-)
 create mode 100644 pkgs/by-name/id/ideviceinstaller/package.nix
 delete mode 100644 pkgs/tools/misc/ideviceinstaller/default.nix

diff --git a/pkgs/by-name/id/ideviceinstaller/package.nix b/pkgs/by-name/id/ideviceinstaller/package.nix
new file mode 100644
index 000000000000..9c677e9e54ab
--- /dev/null
+++ b/pkgs/by-name/id/ideviceinstaller/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  unstableGitUpdater,
+
+  autoreconfHook,
+  pkg-config,
+
+  libimobiledevice,
+  libzip,
+  usbmuxd,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ideviceinstaller";
+  version = "1.1.1-unstable-2024-05-18";
+
+  src = fetchFromGitHub {
+    owner = "libimobiledevice";
+    repo = "ideviceinstaller";
+    rev = "1431d42b568ee78161a41ed02df0de60dc1439d6";
+    hash = "sha256-aXnh2ydukKILPhLv4eSu73IUEZhpin8abaw9e4UCTRk=";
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
+    libimobiledevice
+    libzip
+    usbmuxd
+  ];
+
+  # the package uses zip_get_num_entries, which is deprecated
+  env.NIX_CFLAGS_COMPILE = toString [
+    "-Wno-error=deprecated-declarations"
+  ];
+
+  preAutoreconf = ''
+    export RELEASE_VERSION=${finalAttrs.version}
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/libimobiledevice/ideviceinstaller";
+    description = "List/modify installed apps of iOS devices";
+    longDescription = ''
+      ideviceinstaller is a tool to interact with the installation_proxy
+      of an iOS device allowing to install, upgrade, uninstall, archive, restore
+      and enumerate installed or archived apps.
+    '';
+    license = licenses.gpl2Only;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [
+      aristid
+      frontear
+    ];
+    mainProgram = "ideviceinstaller";
+  };
+})
diff --git a/pkgs/tools/misc/ideviceinstaller/default.nix b/pkgs/tools/misc/ideviceinstaller/default.nix
deleted file mode 100644
index 9c677e9e54ab..000000000000
--- a/pkgs/tools/misc/ideviceinstaller/default.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  unstableGitUpdater,
-
-  autoreconfHook,
-  pkg-config,
-
-  libimobiledevice,
-  libzip,
-  usbmuxd,
-}:
-stdenv.mkDerivation (finalAttrs: {
-  pname = "ideviceinstaller";
-  version = "1.1.1-unstable-2024-05-18";
-
-  src = fetchFromGitHub {
-    owner = "libimobiledevice";
-    repo = "ideviceinstaller";
-    rev = "1431d42b568ee78161a41ed02df0de60dc1439d6";
-    hash = "sha256-aXnh2ydukKILPhLv4eSu73IUEZhpin8abaw9e4UCTRk=";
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
-    libimobiledevice
-    libzip
-    usbmuxd
-  ];
-
-  # the package uses zip_get_num_entries, which is deprecated
-  env.NIX_CFLAGS_COMPILE = toString [
-    "-Wno-error=deprecated-declarations"
-  ];
-
-  preAutoreconf = ''
-    export RELEASE_VERSION=${finalAttrs.version}
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/libimobiledevice/ideviceinstaller";
-    description = "List/modify installed apps of iOS devices";
-    longDescription = ''
-      ideviceinstaller is a tool to interact with the installation_proxy
-      of an iOS device allowing to install, upgrade, uninstall, archive, restore
-      and enumerate installed or archived apps.
-    '';
-    license = licenses.gpl2Only;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [
-      aristid
-      frontear
-    ];
-    mainProgram = "ideviceinstaller";
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 57576e8fbb20..b37222c5f286 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8591,7 +8591,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
-  ideviceinstaller = callPackage ../tools/misc/ideviceinstaller { };
   idevicerestore = callPackage ../tools/misc/idevicerestore { };
 
   inherit (callPackages ../tools/filesystems/irods rec {

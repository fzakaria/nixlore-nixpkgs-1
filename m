From: "Ali Rizvi" <perm-iterate-0b@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] libirecovery: move to pkgs/by-name
Date: Fri, 18 Oct 2024 16:05:23 +0000
Message-ID: <349567.patch.4094b89a2b5c@nixpkgs.nixlore.dev>
In-Reply-To: <349567@nixpkgs.nixlore.dev>
References: <349567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349567/commits/4094b89a2b5cb919088f62f384e6600b4f4ecafb
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libirecovery/package.nix      | 70 +++++++++++++++++++
 .../libraries/libirecovery/default.nix        | 70 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 70 insertions(+), 72 deletions(-)
 create mode 100644 pkgs/by-name/li/libirecovery/package.nix
 delete mode 100644 pkgs/development/libraries/libirecovery/default.nix

diff --git a/pkgs/by-name/li/libirecovery/package.nix b/pkgs/by-name/li/libirecovery/package.nix
new file mode 100644
index 000000000000..f4ba51c652a2
--- /dev/null
+++ b/pkgs/by-name/li/libirecovery/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  unstableGitUpdater,
+
+  autoreconfHook,
+  pkg-config,
+
+  libimobiledevice-glue,
+  libusb1,
+  readline,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libirecovery";
+  version = "1.2.1-unstable-2024-10-10";
+
+  src = fetchFromGitHub {
+    owner = "libimobiledevice";
+    repo = "libirecovery";
+    rev = "2fb767d784c01269a0ded5bacd5539aee3768c35";
+    hash = "sha256-R+oBC7F4op0qoIk3d/WqS4MwzZY3WMAMIqlJfJb188Q=";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+  passthru.updateScript = unstableGitUpdater { };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+
+  buildInputs = [
+    libimobiledevice-glue
+    libusb1
+    readline
+  ];
+
+  preAutoreconf = ''
+    export RELEASE_VERSION=${finalAttrs.version}
+  '';
+
+  # Packager note: Not clear whether this needs a NixOS configuration,
+  # as only the `idevicerestore` binary was tested so far (which worked
+  # without further configuration).
+  configureFlags = [
+    "--with-udevrulesdir=${placeholder "out"}/lib/udev/rules.d"
+    ''--with-udevrule="OWNER=\"root\", GROUP=\"myusergroup\", MODE=\"0660\""''
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/libimobiledevice/libirecovery";
+    description = "Library and utility to talk to iBoot/iBSS via USB on Mac OS X, Windows, and Linux";
+    longDescription = ''
+      libirecovery is a cross-platform library which implements communication to
+      iBoot/iBSS found on Apple's iOS devices via USB. A command-line utility is also
+      provided.
+    '';
+    license = licenses.lgpl21Only;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [
+      frontear
+      nh2
+    ];
+    mainProgram = "irecovery";
+  };
+})
diff --git a/pkgs/development/libraries/libirecovery/default.nix b/pkgs/development/libraries/libirecovery/default.nix
deleted file mode 100644
index f4ba51c652a2..000000000000
--- a/pkgs/development/libraries/libirecovery/default.nix
+++ /dev/null
@@ -1,70 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  unstableGitUpdater,
-
-  autoreconfHook,
-  pkg-config,
-
-  libimobiledevice-glue,
-  libusb1,
-  readline,
-}:
-stdenv.mkDerivation (finalAttrs: {
-  pname = "libirecovery";
-  version = "1.2.1-unstable-2024-10-10";
-
-  src = fetchFromGitHub {
-    owner = "libimobiledevice";
-    repo = "libirecovery";
-    rev = "2fb767d784c01269a0ded5bacd5539aee3768c35";
-    hash = "sha256-R+oBC7F4op0qoIk3d/WqS4MwzZY3WMAMIqlJfJb188Q=";
-  };
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-  passthru.updateScript = unstableGitUpdater { };
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-  ];
-
-  buildInputs = [
-    libimobiledevice-glue
-    libusb1
-    readline
-  ];
-
-  preAutoreconf = ''
-    export RELEASE_VERSION=${finalAttrs.version}
-  '';
-
-  # Packager note: Not clear whether this needs a NixOS configuration,
-  # as only the `idevicerestore` binary was tested so far (which worked
-  # without further configuration).
-  configureFlags = [
-    "--with-udevrulesdir=${placeholder "out"}/lib/udev/rules.d"
-    ''--with-udevrule="OWNER=\"root\", GROUP=\"myusergroup\", MODE=\"0660\""''
-  ];
-
-  meta = with lib; {
-    homepage = "https://github.com/libimobiledevice/libirecovery";
-    description = "Library and utility to talk to iBoot/iBSS via USB on Mac OS X, Windows, and Linux";
-    longDescription = ''
-      libirecovery is a cross-platform library which implements communication to
-      iBoot/iBSS found on Apple's iOS devices via USB. A command-line utility is also
-      provided.
-    '';
-    license = licenses.lgpl21Only;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [
-      frontear
-      nh2
-    ];
-    mainProgram = "irecovery";
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0557a51ad6cf..33fd28ff8fc0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21067,8 +21067,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Carbon;
   };
 
-  libirecovery = callPackage ../development/libraries/libirecovery { };
-
   libivykis = callPackage ../development/libraries/libivykis { };
 
   libkqueue = callPackage ../development/libraries/libkqueue { };

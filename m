From: "Ali Rizvi" <perm-iterate-0b@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] libimobiledevice-glue: move to pkgs/by-name
Date: Thu, 19 Sep 2024 05:10:40 +0000
Message-ID: <342961.patch.de34497562b2@nixpkgs.nixlore.dev>
In-Reply-To: <342961@nixpkgs.nixlore.dev>
References: <342961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342961/commits/de34497562b2c4de0eeac48196f5be7cc1fcfb2c
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../li/libimobiledevice-glue/package.nix      | 49 +++++++++++++++++++
 .../libimobiledevice-glue/default.nix         | 49 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 49 insertions(+), 51 deletions(-)
 create mode 100644 pkgs/by-name/li/libimobiledevice-glue/package.nix
 delete mode 100644 pkgs/development/libraries/libimobiledevice-glue/default.nix

diff --git a/pkgs/by-name/li/libimobiledevice-glue/package.nix b/pkgs/by-name/li/libimobiledevice-glue/package.nix
new file mode 100644
index 000000000000..13d4ad5c3833
--- /dev/null
+++ b/pkgs/by-name/li/libimobiledevice-glue/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  unstableGitUpdater,
+
+  autoreconfHook,
+  pkg-config,
+
+  libplist,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libimobiledevice-glue";
+  version = "1.3.0-unstable-2024-06-16";
+
+  src = fetchFromGitHub {
+    owner = "libimobiledevice";
+    repo = "libimobiledevice-glue";
+    rev = "362f7848ac89b74d9dd113b38b51ecb601f76094";
+    hash = "sha256-+poCrn2YHeH8RQCfWDdnlmJB4Nf+unWUVwn7YwILHIs=";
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
+  propagatedBuildInputs = [
+    libplist
+  ];
+
+  preAutoreconf = ''
+    export RELEASE_VERSION=${finalAttrs.version}
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/libimobiledevice/libimobiledevice-glue";
+    description = "Library with common code used by the libraries and tools around the libimobiledevice project";
+    license = licenses.lgpl21Only;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ frontear ];
+  };
+})
diff --git a/pkgs/development/libraries/libimobiledevice-glue/default.nix b/pkgs/development/libraries/libimobiledevice-glue/default.nix
deleted file mode 100644
index 13d4ad5c3833..000000000000
--- a/pkgs/development/libraries/libimobiledevice-glue/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  unstableGitUpdater,
-
-  autoreconfHook,
-  pkg-config,
-
-  libplist,
-}:
-stdenv.mkDerivation (finalAttrs: {
-  pname = "libimobiledevice-glue";
-  version = "1.3.0-unstable-2024-06-16";
-
-  src = fetchFromGitHub {
-    owner = "libimobiledevice";
-    repo = "libimobiledevice-glue";
-    rev = "362f7848ac89b74d9dd113b38b51ecb601f76094";
-    hash = "sha256-+poCrn2YHeH8RQCfWDdnlmJB4Nf+unWUVwn7YwILHIs=";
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
-  propagatedBuildInputs = [
-    libplist
-  ];
-
-  preAutoreconf = ''
-    export RELEASE_VERSION=${finalAttrs.version}
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/libimobiledevice/libimobiledevice-glue";
-    description = "Library with common code used by the libraries and tools around the libimobiledevice project";
-    license = licenses.lgpl21Only;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ frontear ];
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0557a51ad6cf..25a33836932e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21055,8 +21055,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) SystemConfiguration CoreFoundation;
   };
 
-  libimobiledevice-glue = callPackage ../development/libraries/libimobiledevice-glue { };
-
   libindicator-gtk2 = libindicator.override { gtkVersion = "2"; };
   libindicator-gtk3 = libindicator.override { gtkVersion = "3"; };
   libindicator = callPackage ../development/libraries/libindicator { };

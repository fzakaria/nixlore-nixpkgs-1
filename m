From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] trunk-io: move to by-name
Date: Sun, 08 Sep 2024 07:56:06 +0000
Message-ID: <340457.patch.fcf3c29623e3@nixpkgs.nixlore.dev>
In-Reply-To: <340457@nixpkgs.nixlore.dev>
References: <340457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340457/commits/fcf3c29623e3e2f04d546510ae12ee1d1df0c7dd
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trunk-io/package.nix        | 28 +++++++++++++++++++++
 pkgs/by-name/tr/trunk-io/update.sh          |  7 ++++++
 pkgs/development/tools/trunk-io/default.nix | 28 ---------------------
 pkgs/development/tools/trunk-io/update.sh   |  7 ------
 pkgs/top-level/all-packages.nix             |  2 --
 5 files changed, 35 insertions(+), 37 deletions(-)
 create mode 100644 pkgs/by-name/tr/trunk-io/package.nix
 create mode 100755 pkgs/by-name/tr/trunk-io/update.sh
 delete mode 100644 pkgs/development/tools/trunk-io/default.nix
 delete mode 100755 pkgs/development/tools/trunk-io/update.sh

diff --git a/pkgs/by-name/tr/trunk-io/package.nix b/pkgs/by-name/tr/trunk-io/package.nix
new file mode 100644
index 000000000000..8990dc934113
--- /dev/null
+++ b/pkgs/by-name/tr/trunk-io/package.nix
@@ -0,0 +1,28 @@
+{ lib, stdenv, fetchurl }:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "trunk-io";
+  version = "1.3.1";
+
+  src = fetchurl {
+    url = "https://trunk.io/releases/launcher/${finalAttrs.version}/trunk";
+    hash = "sha256-kiUcc7RFPo7UWzEe2aQ2nrbI3GZ/zfxOlOdWw7YFoAs=";
+  };
+
+  dontUnpack = true;
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    install -D $src $out/bin/trunk
+  '';
+
+  passthru.updateScript = ./update.sh;
+
+  meta = with lib; {
+    homepage = "https://trunk.io/";
+    description = "Developer experience toolkit used to check, test, merge, and monitor code";
+    license = licenses.unfree;
+    maintainers = with maintainers; [ aaronjheng ];
+  };
+})
diff --git a/pkgs/by-name/tr/trunk-io/update.sh b/pkgs/by-name/tr/trunk-io/update.sh
new file mode 100755
index 000000000000..9110bb633527
--- /dev/null
+++ b/pkgs/by-name/tr/trunk-io/update.sh
@@ -0,0 +1,7 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl pcre common-updater-scripts
+
+set -eu -o pipefail
+
+version="$(curl -fsSL https://trunk.io/releases/trunk | grep -Fi 'readonly TRUNK_LAUNCHER_VERSION=' | pcregrep -o1 '"(\d+(?:\.\d+)+)"')"
+update-source-version trunk-io "$version"
diff --git a/pkgs/development/tools/trunk-io/default.nix b/pkgs/development/tools/trunk-io/default.nix
deleted file mode 100644
index 8990dc934113..000000000000
--- a/pkgs/development/tools/trunk-io/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ lib, stdenv, fetchurl }:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "trunk-io";
-  version = "1.3.1";
-
-  src = fetchurl {
-    url = "https://trunk.io/releases/launcher/${finalAttrs.version}/trunk";
-    hash = "sha256-kiUcc7RFPo7UWzEe2aQ2nrbI3GZ/zfxOlOdWw7YFoAs=";
-  };
-
-  dontUnpack = true;
-  dontConfigure = true;
-  dontBuild = true;
-
-  installPhase = ''
-    install -D $src $out/bin/trunk
-  '';
-
-  passthru.updateScript = ./update.sh;
-
-  meta = with lib; {
-    homepage = "https://trunk.io/";
-    description = "Developer experience toolkit used to check, test, merge, and monitor code";
-    license = licenses.unfree;
-    maintainers = with maintainers; [ aaronjheng ];
-  };
-})
diff --git a/pkgs/development/tools/trunk-io/update.sh b/pkgs/development/tools/trunk-io/update.sh
deleted file mode 100755
index 9110bb633527..000000000000
--- a/pkgs/development/tools/trunk-io/update.sh
+++ /dev/null
@@ -1,7 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl pcre common-updater-scripts
-
-set -eu -o pipefail
-
-version="$(curl -fsSL https://trunk.io/releases/trunk | grep -Fi 'readonly TRUNK_LAUNCHER_VERSION=' | pcregrep -o1 '"(\d+(?:\.\d+)+)"')"
-update-source-version trunk-io "$version"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7deff9c7b8c4..0d5287c7fa83 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13292,8 +13292,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) CoreServices SystemConfiguration;
   };
 
-  trunk-io = callPackage ../development/tools/trunk-io { };
-
   trunk-ng = callPackage ../by-name/tr/trunk-ng/package.nix {
     inherit (darwin.apple_sdk.frameworks) CoreServices Security SystemConfiguration;
   };

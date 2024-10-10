From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] darwin.Csu: use mkAppleDerivation
Date: Thu, 10 Oct 2024 22:38:15 +0000
Message-ID: <347814.patch.b8dbc16f1b62@nixpkgs.nixlore.dev>
In-Reply-To: <347814@nixpkgs.nixlore.dev>
References: <347814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347814/commits/b8dbc16f1b625a6fd171e0a56e2b796aa4c66222
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../apple-source-releases/Csu/default.nix     | 29 -----------------
 .../apple-source-releases/Csu/package.nix     | 31 +++++++++++++++++++
 .../Csu/setup-hooks/add-Csu-lib-path.sh       |  4 +++
 .../darwin/apple-source-releases/default.nix  |  2 +-
 .../apple-source-releases/versions.json       |  4 +++
 5 files changed, 40 insertions(+), 30 deletions(-)
 delete mode 100644 pkgs/os-specific/darwin/apple-source-releases/Csu/default.nix
 create mode 100644 pkgs/os-specific/darwin/apple-source-releases/Csu/package.nix
 create mode 100644 pkgs/os-specific/darwin/apple-source-releases/Csu/setup-hooks/add-Csu-lib-path.sh

diff --git a/pkgs/os-specific/darwin/apple-source-releases/Csu/default.nix b/pkgs/os-specific/darwin/apple-source-releases/Csu/default.nix
deleted file mode 100644
index 8cb478d0874c..000000000000
--- a/pkgs/os-specific/darwin/apple-source-releases/Csu/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ lib, appleDerivation', stdenv }:
-
-appleDerivation' stdenv {
-
-  prePatch = ''
-    substituteInPlace Makefile \
-      --replace /usr/lib /lib \
-      --replace /usr/local/lib /lib \
-      --replace /usr/bin "" \
-      --replace /bin/ "" \
-      --replace "CC = " "#" \
-      --replace "SDK_DIR = " "SDK_DIR = . #" \
-
-    # Mac OS didn't support rpaths back before 10.5, but we don't care about it.
-    substituteInPlace Makefile \
-      --replace -mmacosx-version-min=10.4 -mmacosx-version-min=10.6 \
-      --replace -mmacosx-version-min=10.5 -mmacosx-version-min=10.6
-  '';
-
-  installFlags = [ "DSTROOT=$(out)" ];
-  enableParallelInstalling = false; # cp: cannot create regular file '$out/lib/crt1.10.6.o'
-
-  meta = with lib; {
-    description = "Apple's common startup stubs for darwin";
-    maintainers = with maintainers; [ copumpkin ];
-    platforms   = platforms.darwin;
-    license     = licenses.apple-psl20;
-  };
-}
diff --git a/pkgs/os-specific/darwin/apple-source-releases/Csu/package.nix b/pkgs/os-specific/darwin/apple-source-releases/Csu/package.nix
new file mode 100644
index 000000000000..32e4a82f7019
--- /dev/null
+++ b/pkgs/os-specific/darwin/apple-source-releases/Csu/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  makeSetupHook,
+  mkAppleDerivation,
+  stdenv,
+}:
+
+mkAppleDerivation {
+  releaseName = "Csu";
+
+  makeFlags = [
+    "CC=${stdenv.cc.targetPrefix}clang"
+    "CHMOD=chmod"
+    "MKDIR=mkdir"
+    "USRLIBDIR=/lib"
+    "LOCLIBDIR=/lib"
+  ];
+
+  installFlags = [ "DSTROOT=$(out)" ];
+
+  setupHooks = [
+    ../../../../build-support/setup-hooks/role.bash
+    # ccWrapper_addCVars doesn’t add Csu to `NIX_LDFLAGS` because it contains objects and no dylibs.
+    ./setup-hooks/add-Csu-lib-path.sh
+  ];
+
+  meta = {
+    description = "Common startup stubs for Darwin";
+    badPlatforms = [ lib.systems.inspect.patterns.isAarch ];
+  };
+}
diff --git a/pkgs/os-specific/darwin/apple-source-releases/Csu/setup-hooks/add-Csu-lib-path.sh b/pkgs/os-specific/darwin/apple-source-releases/Csu/setup-hooks/add-Csu-lib-path.sh
new file mode 100644
index 000000000000..ddec8444f4c7
--- /dev/null
+++ b/pkgs/os-specific/darwin/apple-source-releases/Csu/setup-hooks/add-Csu-lib-path.sh
@@ -0,0 +1,4 @@
+local role_post
+getHostRole
+export NIX_LDFLAGS${role_post}+=" -L@out@/lib"
+unset -v role_post
diff --git a/pkgs/os-specific/darwin/apple-source-releases/default.nix b/pkgs/os-specific/darwin/apple-source-releases/default.nix
index 75b3b5445c21..46214524dea8 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/default.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/default.nix
@@ -268,7 +268,7 @@ developerToolsPackages_11_3_1 // macosPackages_11_0_1 // {
       inherit (pkgs.darwin.apple_sdk.libs) xpc;
     };
     copyfile        = callPackage ./copyfile/package.nix { };
-    Csu             = applePackage "Csu"               "osx-10.11.6"     "sha256-h6a/sQMEVeFxKNWAPgKBXjWhyL2L2nvX9BQUMaTQ6sY=" {};
+    Csu             = callPackage ./Csu/package.nix { };
     dtrace          = applePackage "dtrace"            "osx-10.12.6"     "sha256-Icr22ozixHquI0kRB2XZ+LlxD6V46sJHsHy4L/tDXZg=" {};
     dyld            = applePackage "dyld"              "osx-10.12.6"     "sha256-JmKnOZtBPf96zEx7vhYHLBSTOPyKN71IdYE3R0IeJww=" {};
     eap8021x        = applePackage "eap8021x"          "osx-10.11.6"     "sha256-54P3+YhVhOanoZQoqswDnr/GbR/AdEERse135nyuIQo=" {};
diff --git a/pkgs/os-specific/darwin/apple-source-releases/versions.json b/pkgs/os-specific/darwin/apple-source-releases/versions.json
index b67bc6703627..852f4c6b37e5 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/versions.json
+++ b/pkgs/os-specific/darwin/apple-source-releases/versions.json
@@ -3,6 +3,10 @@
     "hash": "sha256-O9/EOsbK5ZXxh6iDSTwGWWrY5GX/viUwdfG3tdvZwcQ=",
     "version": "140.1"
   },
+  "Csu": {
+    "hash": "sha256-l8RI8aiin7ovZuoDh54thDmd/b502w+dtjN5ZoISZBg=",
+    "version": "88"
+  },
   "adv_cmds": {
     "hash": "sha256-Ztp8ALWcviEpthoiY8ttWzGI8OcsLzsULjlqe8GIzw8=",
     "version": "163"

From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] darwin.basic_cmds: convert to Meson and use mkAppleDerivation
Date: Thu, 10 Oct 2024 22:38:11 +0000
Message-ID: <347814.patch.94b14746e0bc@nixpkgs.nixlore.dev>
In-Reply-To: <347814@nixpkgs.nixlore.dev>
References: <347814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347814/commits/94b14746e0bc79dc0457175523761514acb9af8a
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../basic_cmds/default.nix                    | 32 -------------------
 .../basic_cmds/meson.build.in                 | 25 +++++++++++++++
 .../basic_cmds/package.nix                    | 20 ++++++++++++
 .../darwin/apple-source-releases/default.nix  |  2 +-
 .../apple-source-releases/versions.json       |  4 +++
 5 files changed, 50 insertions(+), 33 deletions(-)
 delete mode 100644 pkgs/os-specific/darwin/apple-source-releases/basic_cmds/default.nix
 create mode 100644 pkgs/os-specific/darwin/apple-source-releases/basic_cmds/meson.build.in
 create mode 100644 pkgs/os-specific/darwin/apple-source-releases/basic_cmds/package.nix

diff --git a/pkgs/os-specific/darwin/apple-source-releases/basic_cmds/default.nix b/pkgs/os-specific/darwin/apple-source-releases/basic_cmds/default.nix
deleted file mode 100644
index 7d011d2d8cc8..000000000000
--- a/pkgs/os-specific/darwin/apple-source-releases/basic_cmds/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{ lib, appleDerivation, xcbuildHook }:
-
-appleDerivation {
-  nativeBuildInputs = [ xcbuildHook ];
-
-  # These PBXcp calls should be patched in xcbuild to allow them to
-  # automatically be prefixed.
-  patchPhase = ''
-    substituteInPlace basic_cmds.xcodeproj/project.pbxproj \
-      --replace "dstPath = /usr/share/man/man1;" "dstPath = $out/share/man/man1;" \
-      --replace "dstPath = /usr/share/man/man5;" "dstPath = $out/share/man/man5;"
-  '';
-
-  # temporary install phase until xcodebuild has "install" support
-  installPhase = ''
-    for f in Products/Release/*; do
-      if [ -f $f ]; then
-        install -D $f $out/bin/$(basename $f)
-      fi
-    done
-
-    for n in 1; do
-      mkdir -p $out/share/man/man$n
-      install */*.$n $out/share/man/man$n
-    done
-  '';
-
-  meta = {
-    platforms = lib.platforms.darwin;
-    maintainers = with lib.maintainers; [ matthewbauer ];
-  };
-}
diff --git a/pkgs/os-specific/darwin/apple-source-releases/basic_cmds/meson.build.in b/pkgs/os-specific/darwin/apple-source-releases/basic_cmds/meson.build.in
new file mode 100644
index 000000000000..e8f364c364e0
--- /dev/null
+++ b/pkgs/os-specific/darwin/apple-source-releases/basic_cmds/meson.build.in
@@ -0,0 +1,25 @@
+# Build settings based on the upstream Xcode project.
+# See: https://github.com/apple-oss-distributions/basic_cmds/blob/main/basic_cmds.xcodeproj/project.pbxproj
+
+# Project settings
+project('basic_cmds', 'c', version : '@version@')
+
+
+# Dependencies
+cc = meson.get_compiler('c')
+
+
+# Binaries
+executable(
+    'mesg',
+    install : true,
+    sources : [ 'mesg/mesg.c' ],
+)
+install_man('mesg/mesg.1')
+
+executable(
+    'write',
+    install : true,
+    sources : [ 'write/write.c' ],
+)
+install_man('write/write.1')
diff --git a/pkgs/os-specific/darwin/apple-source-releases/basic_cmds/package.nix b/pkgs/os-specific/darwin/apple-source-releases/basic_cmds/package.nix
new file mode 100644
index 000000000000..8d5b63888479
--- /dev/null
+++ b/pkgs/os-specific/darwin/apple-source-releases/basic_cmds/package.nix
@@ -0,0 +1,20 @@
+{ lib, mkAppleDerivation }:
+
+mkAppleDerivation {
+  releaseName = "basic_cmds";
+
+  outputs = [
+    "out"
+    "man"
+  ];
+
+  xcodeHash = "sha256-c1qADIrlwWCvKHPa1/s8jW1Eo+7RT8y7yExYNifFF3s=";
+
+  meta = {
+    description = "Basic commands for Darwin";
+    license = [
+      lib.licenses.isc
+      lib.licenses.bsd3
+    ];
+  };
+}
diff --git a/pkgs/os-specific/darwin/apple-source-releases/default.nix b/pkgs/os-specific/darwin/apple-source-releases/default.nix
index 47e170e0a142..37f1346b9189 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/default.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/default.nix
@@ -309,7 +309,7 @@ developerToolsPackages_11_3_1 // macosPackages_11_0_1 // {
     hfs             = applePackage "hfs"               "osx-10.12.6"     "sha256-eGi18HQFJrU5UHoBOE0LqO5gQ0xOf8+OJuAWQljfKE4=" {};
     Librpcsvc       = applePackage "Librpcsvc"         "osx-10.11.6"     "sha256-YHbGws901xONzAbo6sB5zSea4Wp0sgYUJ8YgwVfWxnE=" {};
     adv_cmds        = callPackage ./adv_cmds/package.nix { };
-    basic_cmds      = applePackage "basic_cmds"        "osx-10.11.6"     "sha256-BYPPTg4/7x6RPs0WwwQlkNiZxxArV+7EVe6bM+a/I6Q=" {};
+    basic_cmds      = callPackage ./basic_cmds/package.nix { };
     developer_cmds  = applePackage "developer_cmds"    "osx-10.11.6"     "sha256-h0wMVlS6QdRvKOVJ74W9ziHYGApjvnk77AIR6ukYBRo=" {};
     diskdev_cmds    = applePackage "diskdev_cmds"      "osx-10.11.6"     "sha256-VX+hcZ7JhOA8EhwLloPlM3Yx79RXp9OYHV9Mi10uw3Q=" {
       macosPackages_11_0_1 = macosPackages_11_0_1;
diff --git a/pkgs/os-specific/darwin/apple-source-releases/versions.json b/pkgs/os-specific/darwin/apple-source-releases/versions.json
index 1f50c6ad5dd9..221651746351 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/versions.json
+++ b/pkgs/os-specific/darwin/apple-source-releases/versions.json
@@ -6,5 +6,9 @@
   "adv_cmds": {
     "hash": "sha256-Ztp8ALWcviEpthoiY8ttWzGI8OcsLzsULjlqe8GIzw8=",
     "version": "163"
+  },
+  "basic_cmds": {
+    "hash": "sha256-BYPPTg4/7x6RPs0WwwQlkNiZxxArV+7EVe6bM+a/I6Q=",
+    "version": "55"
   }
 }

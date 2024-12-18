From: "Beardhatcode" <git@beardhatcode.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/16] nextcloudXXPackages.apps.recognize: suport nextcloud 29 and 28
Date: Wed, 18 Dec 2024 18:07:46 +0000
Message-ID: <366241.patch.4558543f8b27@nixpkgs.nixlore.dev>
In-Reply-To: <366241@nixpkgs.nixlore.dev>
References: <366241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366241/commits/4558543f8b27f176bf7d2aa29bf8856bb781efbf
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0479e6ee96243861e13bd9343e59feeb621dd3c9)
---
 .../nextcloud/packages/apps/recognize.nix     | 35 ++++++++++++++++---
 pkgs/servers/nextcloud/packages/default.nix   |  4 ++-
 .../servers/nextcloud/packages/thirdparty.nix |  3 +-
 3 files changed, 36 insertions(+), 6 deletions(-)

diff --git a/pkgs/servers/nextcloud/packages/apps/recognize.nix b/pkgs/servers/nextcloud/packages/apps/recognize.nix
index 0591d8926481..0002c571e118 100644
--- a/pkgs/servers/nextcloud/packages/apps/recognize.nix
+++ b/pkgs/servers/nextcloud/packages/apps/recognize.nix
@@ -9,23 +9,48 @@
 
   # Current derivation only suports linux-x86_64 (contributions welcome, without libTensorflow builtin webassembly can be used)
   useLibTensorflow ? stdenv.isx86_64 && stdenv.isLinux,
+
+  ncVersion,
 }:
+let
+  latestVersionForNc = {
+    "30" = {
+      version = "8.2.0";
+      appHash = "sha256-CAORqBdxNQ0x+xIVY2zI07jvsKHaa7eH0jpVuP0eSW4=";
+      modelHash = "sha256-s8MQOLU490/Vr/U4GaGlbdrykOAQOKeWE5+tCzn6Dew=";
+    };
+    "29" = {
+      version = "7.1.0";
+      appHash = "sha256-qR4SrTHFAc4YWiZAsL94XcH4VZqYtkRLa0y+NdiFZus=";
+      modelHash = "sha256-M/j5wVOBLR7xMVJQWDUWAzLajRUBYEzHSNBsRSBUgfM=";
+    };
+    "28" = {
+      # Once this version is no longer supported, we can remove the getAppValue replacements below
+      # The getAppValueString stuff will need to remain
+      version = "6.1.0";
+      appHash = "sha256-225r2JnDOoURvLmzpmHp/QL6GDx9124/YTywbxH3/rk=";
+      modelHash = "sha256-4mhQM/ajpwjqTb8jSbEIdtSRrWZEOaMZQXAwcfSRQ/M=";
+    };
+  };
+  currentVersionInfo = latestVersionForNc.${ncVersion};
+in
 stdenv.mkDerivation rec {
+
   pname = "nextcloud-app-recognise";
-  version = "8.2.0";
+  version = currentVersionInfo.version;
 
   srcs =
     [
       (fetchurl {
         inherit version;
         url = "https://github.com/nextcloud/recognize/releases/download/v${version}/recognize-${version}.tar.gz";
-        hash = "sha256-CAORqBdxNQ0x+xIVY2zI07jvsKHaa7eH0jpVuP0eSW4=";
+        hash = currentVersionInfo.appHash;
       })
 
       (fetchurl {
         inherit version;
         url = "https://github.com/nextcloud/recognize/archive/refs/tags/v${version}.tar.gz";
-        hash = "sha256-s8MQOLU490/Vr/U4GaGlbdrykOAQOKeWE5+tCzn6Dew=";
+        hash = currentVersionInfo.modelHash;
       })
     ]
     ++ lib.optionals useLibTensorflow [
@@ -57,7 +82,9 @@ stdenv.mkDerivation rec {
     substituteInPlace recognize/lib/**/*.php \
       --replace-quiet "\$this->settingsService->getSetting('node_binary')" "'${nodejs}/bin/node'" \
       --replace-quiet "\$this->config->getAppValueString('node_binary', '""')" "'${nodejs}/bin/node'" \
-      --replace-quiet "\$this->config->getAppValueString('node_binary')" "'${nodejs}/bin/node'"
+      --replace-quiet "\$this->config->getAppValueString('node_binary')" "'${nodejs}/bin/node'" \
+      --replace-quiet "\$this->config->getAppValue('node_binary', '""')" "'${nodejs}/bin/node'" \
+      --replace-quiet "\$this->config->getAppValue('node_binary')" "'${nodejs}/bin/node'"
     test "$(grep "get[a-zA-Z]*('node_binary'" recognize/lib/**/*.php | wc -l)" -eq 0
 
 
diff --git a/pkgs/servers/nextcloud/packages/default.nix b/pkgs/servers/nextcloud/packages/default.nix
index bc3534b8aefb..24eeec3c5557 100644
--- a/pkgs/servers/nextcloud/packages/default.nix
+++ b/pkgs/servers/nextcloud/packages/default.nix
@@ -55,4 +55,6 @@ let
     ) generatedJson;
 
 in
-(lib.makeExtensible (_: (lib.makeScope newScope packages))).extend (import ./thirdparty.nix)
+(lib.makeExtensible (_: (lib.makeScope newScope packages))).extend (
+  import ./thirdparty.nix { inherit ncVersion; }
+)
diff --git a/pkgs/servers/nextcloud/packages/thirdparty.nix b/pkgs/servers/nextcloud/packages/thirdparty.nix
index 08b4de657527..6ea612cf9ec6 100644
--- a/pkgs/servers/nextcloud/packages/thirdparty.nix
+++ b/pkgs/servers/nextcloud/packages/thirdparty.nix
@@ -1,3 +1,4 @@
+{ ncVersion }:
 _:
 { apps, callPackage, ... }:
 {
@@ -6,7 +7,7 @@ _:
     self: super: {
 
       hmr_enabler = callPackage ./apps/hmr_enabler.nix { };
-      recognize = callPackage ./apps/recognize.nix { };
+      recognize = callPackage ./apps/recognize.nix { inherit ncVersion; };
 
     }
   );

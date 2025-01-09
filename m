From: "Lukas Mertens" <git@lukas-mertens.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/nexus: upgrade jdk from 8 to 17
Date: Thu, 09 Jan 2025 20:31:49 +0000
Message-ID: <372472.patch.d4de3ca34868@nixpkgs.nixlore.dev>
In-Reply-To: <372472@nixpkgs.nixlore.dev>
References: <372472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372472/commits/d4de3ca34868e6bd266c41f89f2b7b1d0ccd8bdb
X-GitHub-Login: lukas-mertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/nexus.nix | 4 +---
 pkgs/by-name/ne/nexus/package.nix         | 4 ++--
 2 files changed, 3 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/web-apps/nexus.nix b/nixos/modules/services/web-apps/nexus.nix
index fdf42ace6b0e..1948e23aeb45 100644
--- a/nixos/modules/services/web-apps/nexus.nix
+++ b/nixos/modules/services/web-apps/nexus.nix
@@ -14,7 +14,7 @@ in
 
       package = lib.mkPackageOption pkgs "nexus" { };
 
-      jdkPackage = lib.mkPackageOption pkgs "openjdk8" { };
+      jdkPackage = lib.mkPackageOption pkgs "openjdk17" { };
 
       user = mkOption {
         type = types.str;
@@ -53,7 +53,6 @@ in
           -Xmx1200M
           -XX:MaxDirectMemorySize=2G
           -XX:+UnlockDiagnosticVMOptions
-          -XX:+UnsyncloadClass
           -XX:+LogVMOutput
           -XX:LogFile=${cfg.home}/nexus3/log/jvm.log
           -XX:-OmitStackTraceInFastThrow
@@ -73,7 +72,6 @@ in
             -Xmx1200M
             -XX:MaxDirectMemorySize=2G
             -XX:+UnlockDiagnosticVMOptions
-            -XX:+UnsyncloadClass
             -XX:+LogVMOutput
             -XX:LogFile=''${home}/nexus3/log/jvm.log
             -XX:-OmitStackTraceInFastThrow
diff --git a/pkgs/by-name/ne/nexus/package.nix b/pkgs/by-name/ne/nexus/package.nix
index 401511fedd68..16df0d9eeddf 100644
--- a/pkgs/by-name/ne/nexus/package.nix
+++ b/pkgs/by-name/ne/nexus/package.nix
@@ -13,8 +13,8 @@ stdenv.mkDerivation rec {
   version = "3.70.1-02";
 
   src = fetchurl {
-    url = "https://download.sonatype.com/nexus/3/nexus-${version}-unix.tar.gz";
-    hash = "sha256-oBappm8WRcgyD5HWqJKPbMHjlwCUo9y5+FtB2Kq1PCE=";
+    url = "https://download.sonatype.com/nexus/3/nexus-${version}-java11-unix.tar.gz";
+    hash = "sha256-OMb4HXjC9q5GH0kdkyHTbpj/Lhnu42UnDZvJI3fTZYg=";
   };
 
   preferLocalBuild = true;

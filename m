From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] graalvmPackages.graalvm-oracle: 23.0.2 -> 24
Date: Mon, 07 Jul 2025 03:25:14 +0000
Message-ID: <423088.patch.2ae4f14d255c@nixpkgs.nixlore.dev>
In-Reply-To: <423088@nixpkgs.nixlore.dev>
References: <423088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423088/commits/2ae4f14d255cc31f0fdba07926c89e4eea55345b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/compilers/graalvm/default.nix |  5 +++--
 .../graalvm/graalvm-oracle/default.nix        |  2 +-
 .../graalvm/graalvm-oracle/hashes.nix         | 20 +++++++++----------
 3 files changed, 14 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/compilers/graalvm/default.nix b/pkgs/development/compilers/graalvm/default.nix
index 543ffceee8dc..fc404d46d164 100644
--- a/pkgs/development/compilers/graalvm/default.nix
+++ b/pkgs/development/compilers/graalvm/default.nix
@@ -23,11 +23,12 @@ lib.makeScope pkgs.newScope (
 
     truffleruby = self.callPackage ./community-edition/truffleruby { };
 
-    graalvm-oracle_23 = self.callPackage ./graalvm-oracle { version = "23"; };
+    graalvm-oracle_24 = self.callPackage ./graalvm-oracle { version = "24"; };
     graalvm-oracle_17 = self.callPackage ./graalvm-oracle { version = "17"; };
-    graalvm-oracle = self.graalvm-oracle_23;
+    graalvm-oracle = self.graalvm-oracle_24;
   }
   // lib.optionalAttrs config.allowAliases {
     graalvm-oracle_22 = throw "GraalVM 22 is EOL, use a newer version instead";
+    graalvm-oracle_23 = throw "GraalVM 23 is EOL, use a newer version instead";
   }
 )
diff --git a/pkgs/development/compilers/graalvm/graalvm-oracle/default.nix b/pkgs/development/compilers/graalvm/graalvm-oracle/default.nix
index 2f362857a3c9..d700c8cb78e5 100644
--- a/pkgs/development/compilers/graalvm/graalvm-oracle/default.nix
+++ b/pkgs/development/compilers/graalvm/graalvm-oracle/default.nix
@@ -4,7 +4,7 @@
   fetchurl,
   graalvmPackages,
   useMusl ? false,
-  version ? "23",
+  version ? "24",
 }:
 
 graalvmPackages.buildGraalvm {
diff --git a/pkgs/development/compilers/graalvm/graalvm-oracle/hashes.nix b/pkgs/development/compilers/graalvm/graalvm-oracle/hashes.nix
index ea5de7396f10..d74cf3fd6a88 100644
--- a/pkgs/development/compilers/graalvm/graalvm-oracle/hashes.nix
+++ b/pkgs/development/compilers/graalvm/graalvm-oracle/hashes.nix
@@ -1,25 +1,25 @@
 # To update, get the latest URLs from Archive Downloads, eg.
-# https://www.oracle.com/java/technologies/javase/graalvm-jdk23-archive-downloads.html
+# https://www.oracle.com/java/technologies/javase/graalvm-jdk24-archive-downloads.html
 # Then run this script:
 # $ rg -No "(https://.+)\"" -r '$1' pkgs/development/compilers/graalvm/graalvm-oracle/hashes.nix | \
 #   parallel -k 'echo {}; nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri $(curl -s {}.sha256)'
 {
-  "23" = {
+  "24" = {
     "aarch64-linux" = {
-      hash = "sha256-VlB664/l7NWFQrPE3vEJvCXkEzKEJ0ck/HNU5pGGTwU=";
-      url = "https://download.oracle.com/graalvm/23/archive/graalvm-jdk-23.0.2_linux-aarch64_bin.tar.gz";
+      hash = "sha256-YV3zrZOA7hzFiIb7y+ifDar0oZM4JWeuYKbDoCjcg0o=";
+      url = "https://download.oracle.com/graalvm/24/archive/graalvm-jdk-24_linux-aarch64_bin.tar.gz";
     };
     "x86_64-linux" = {
-      hash = "sha256-2wmx/hi4PzOK+bMpFEN3SzFw2euhdTjOLuOcXm1gHfw=";
-      url = "https://download.oracle.com/graalvm/23/archive/graalvm-jdk-23.0.2_linux-x64_bin.tar.gz";
+      hash = "sha256-rldxp7TvhAQeDZAI91SEn6sUqldGgeATDrJ2BvPfsBI=";
+      url = "https://download.oracle.com/graalvm/24/archive/graalvm-jdk-24_linux-x64_bin.tar.gz";
     };
     "x86_64-darwin" = {
-      hash = "sha256-tFmfv9OUMEqE6UNb98ZzBp1P4MVl0tRNcPD29YBM6jU=";
-      url = "https://download.oracle.com/graalvm/23/archive/graalvm-jdk-23.0.2_macos-x64_bin.tar.gz";
+      hash = "sha256-TIIOuVVPNzRN2WC+nv7vmHZc5B4flYpteJrjjiXrbRk=";
+      url = "https://download.oracle.com/graalvm/24/archive/graalvm-jdk-24_macos-x64_bin.tar.gz";
     };
     "aarch64-darwin" = {
-      hash = "sha256-DmRLktA9Ob30hC43i4sicT+qpO2ujv/w2pkp0eBN0Ms=";
-      url = "https://download.oracle.com/graalvm/23/archive/graalvm-jdk-23.0.2_macos-aarch64_bin.tar.gz";
+      hash = "sha256-rP4hiPk9RNwP6cDe5nZe2MXMeJzj8dZiXGjohqasg6s=";
+      url = "https://download.oracle.com/graalvm/24/archive/graalvm-jdk-24_macos-aarch64_bin.tar.gz";
     };
   };
   "17" = {

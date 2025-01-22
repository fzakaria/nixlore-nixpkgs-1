From: "SirYwell" <hannesgreule@outlook.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] graalvmPackages.graalvm-oracle: 22.0.2 -> 23.0.2
Date: Wed, 22 Jan 2025 14:08:03 +0000
Message-ID: <375848.patch.629b6e259b54@nixpkgs.nixlore.dev>
In-Reply-To: <375848@nixpkgs.nixlore.dev>
References: <375848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375848/commits/629b6e259b546e2e40681918a6314d98b3409b82
X-GitHub-Login: SirYwell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/graalvm/default.nix |  4 ++--
 .../graalvm/graalvm-oracle/default.nix         |  2 +-
 .../graalvm/graalvm-oracle/hashes.nix          | 18 +++++++++---------
 3 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/compilers/graalvm/default.nix b/pkgs/development/compilers/graalvm/default.nix
index 9d95aae487fd..ad9fec4f9237 100644
--- a/pkgs/development/compilers/graalvm/default.nix
+++ b/pkgs/development/compilers/graalvm/default.nix
@@ -17,7 +17,7 @@ lib.makeScope pkgs.newScope (self: {
 
   truffleruby = self.callPackage ./community-edition/truffleruby { };
 
-  graalvm-oracle_22 = self.callPackage ./graalvm-oracle { version = "22"; };
+  graalvm-oracle_23 = self.callPackage ./graalvm-oracle { version = "23"; };
   graalvm-oracle_17 = self.callPackage ./graalvm-oracle { version = "17"; };
-  graalvm-oracle = self.graalvm-oracle_22;
+  graalvm-oracle = self.graalvm-oracle_23;
 })
diff --git a/pkgs/development/compilers/graalvm/graalvm-oracle/default.nix b/pkgs/development/compilers/graalvm/graalvm-oracle/default.nix
index d8a9f14e70e3..2f362857a3c9 100644
--- a/pkgs/development/compilers/graalvm/graalvm-oracle/default.nix
+++ b/pkgs/development/compilers/graalvm/graalvm-oracle/default.nix
@@ -4,7 +4,7 @@
   fetchurl,
   graalvmPackages,
   useMusl ? false,
-  version ? "22",
+  version ? "23",
 }:
 
 graalvmPackages.buildGraalvm {
diff --git a/pkgs/development/compilers/graalvm/graalvm-oracle/hashes.nix b/pkgs/development/compilers/graalvm/graalvm-oracle/hashes.nix
index bdcbdc0898a4..52d5f2212b1b 100644
--- a/pkgs/development/compilers/graalvm/graalvm-oracle/hashes.nix
+++ b/pkgs/development/compilers/graalvm/graalvm-oracle/hashes.nix
@@ -4,22 +4,22 @@
 # $ rg -No "(https://.+)\"" -r '$1' pkgs/development/compilers/graalvm/graalvm-oracle/hashes.nix | \
 #   parallel -k 'echo {}; nix hash convert --hash-algo sha256 --to sri $(curl -s {}.sha256)'
 {
-  "22" = {
+  "23" = {
     "aarch64-linux" = {
-      hash = "sha256-skemwlgUzJzqm2XOyKkjblIwKnHDSqpzdunrMB+Dlvs=";
-      url = "https://download.oracle.com/graalvm/22/archive/graalvm-jdk-22.0.2_linux-aarch64_bin.tar.gz";
+      hash = "sha256-VlB664/l7NWFQrPE3vEJvCXkEzKEJ0ck/HNU5pGGTwU=";
+      url = "https://download.oracle.com/graalvm/23/archive/graalvm-jdk-23.0.2_linux-aarch64_bin.tar.gz";
     };
     "x86_64-linux" = {
-      hash = "sha256-GIGqLEMbBQbssXBDmDKwU7dXNo1xCb1CIpjKI+eTnNA=";
-      url = "https://download.oracle.com/graalvm/22/archive/graalvm-jdk-22.0.2_linux-x64_bin.tar.gz";
+      hash = "sha256-2wmx/hi4PzOK+bMpFEN3SzFw2euhdTjOLuOcXm1gHfw=";
+      url = "https://download.oracle.com/graalvm/23/archive/graalvm-jdk-23.0.2_linux-x64_bin.tar.gz";
     };
     "x86_64-darwin" = {
-      hash = "sha256-n8vz/5bzjzHi9ZC7Yq3xngZVNcguJ7X9dC3vAFvvNSg=";
-      url = "https://download.oracle.com/graalvm/22/archive/graalvm-jdk-22.0.2_macos-x64_bin.tar.gz";
+      hash = "sha256-tFmfv9OUMEqE6UNb98ZzBp1P4MVl0tRNcPD29YBM6jU=";
+      url = "https://download.oracle.com/graalvm/23/archive/graalvm-jdk-23.0.2_macos-x64_bin.tar.gz";
     };
     "aarch64-darwin" = {
-      hash = "sha256-O4IYBkBDJXRrCj3jISgSPVje85W2kd8cQmedlzfVh+c=";
-      url = "https://download.oracle.com/graalvm/22/archive/graalvm-jdk-22.0.2_macos-aarch64_bin.tar.gz";
+      hash = "sha256-DmRLktA9Ob30hC43i4sicT+qpO2ujv/w2pkp0eBN0Ms=";
+      url = "https://download.oracle.com/graalvm/23/archive/graalvm-jdk-23.0.2_macos-aarch64_bin.tar.gz";
     };
   };
   "17" = {

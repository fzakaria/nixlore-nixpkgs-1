From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] graalvmPackages: format
Date: Wed, 22 Jan 2025 14:08:05 +0000
Message-ID: <375848.patch.9c30566d89e6@nixpkgs.nixlore.dev>
In-Reply-To: <375848@nixpkgs.nixlore.dev>
References: <375848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375848/commits/9c30566d89e617043a1ffd442606121fc1673051
X-GitHub-Login: SirYwell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/compilers/graalvm/default.nix | 40 +++++++++++--------
 1 file changed, 24 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/compilers/graalvm/default.nix b/pkgs/development/compilers/graalvm/default.nix
index 768a318a6d94..543ffceee8dc 100644
--- a/pkgs/development/compilers/graalvm/default.nix
+++ b/pkgs/development/compilers/graalvm/default.nix
@@ -1,25 +1,33 @@
-{ lib, pkgs, config }:
+{
+  lib,
+  pkgs,
+  config,
+}:
 
-lib.makeScope pkgs.newScope (self: {
-  buildGraalvm = self.callPackage ./community-edition/buildGraalvm.nix;
+lib.makeScope pkgs.newScope (
+  self:
+  {
+    buildGraalvm = self.callPackage ./community-edition/buildGraalvm.nix;
 
-  buildGraalvmProduct = self.callPackage ./community-edition/buildGraalvmProduct.nix;
+    buildGraalvmProduct = self.callPackage ./community-edition/buildGraalvmProduct.nix;
 
-  graalvm-ce = self.callPackage ./community-edition/graalvm-ce { };
+    graalvm-ce = self.callPackage ./community-edition/graalvm-ce { };
 
-  graalvm-ce-musl = self.callPackage ./community-edition/graalvm-ce { useMusl = true; };
+    graalvm-ce-musl = self.callPackage ./community-edition/graalvm-ce { useMusl = true; };
 
-  graaljs = self.callPackage ./community-edition/graaljs { };
+    graaljs = self.callPackage ./community-edition/graaljs { };
 
-  graalnodejs = self.callPackage ./community-edition/graalnodejs { };
+    graalnodejs = self.callPackage ./community-edition/graalnodejs { };
 
-  graalpy = self.callPackage ./community-edition/graalpy { };
+    graalpy = self.callPackage ./community-edition/graalpy { };
 
-  truffleruby = self.callPackage ./community-edition/truffleruby { };
+    truffleruby = self.callPackage ./community-edition/truffleruby { };
 
-  graalvm-oracle_23 = self.callPackage ./graalvm-oracle { version = "23"; };
-  graalvm-oracle_17 = self.callPackage ./graalvm-oracle { version = "17"; };
-  graalvm-oracle = self.graalvm-oracle_23;
-} // lib.optionalAttrs config.allowAliases {
-  graalvm-oracle_22 = throw "GraalVM 22 is EOL, use a newer version instead";
-})
+    graalvm-oracle_23 = self.callPackage ./graalvm-oracle { version = "23"; };
+    graalvm-oracle_17 = self.callPackage ./graalvm-oracle { version = "17"; };
+    graalvm-oracle = self.graalvm-oracle_23;
+  }
+  // lib.optionalAttrs config.allowAliases {
+    graalvm-oracle_22 = throw "GraalVM 22 is EOL, use a newer version instead";
+  }
+)

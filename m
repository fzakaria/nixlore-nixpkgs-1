From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] graalvmPackages.graalvm-oracle_22: add alias for removed version
Date: Wed, 22 Jan 2025 14:08:04 +0000
Message-ID: <375848.patch.8836df079e80@nixpkgs.nixlore.dev>
In-Reply-To: <375848@nixpkgs.nixlore.dev>
References: <375848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375848/commits/8836df079e80676722a647720e1e6f503cc8e9d4
X-GitHub-Login: SirYwell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/graalvm/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/graalvm/default.nix b/pkgs/development/compilers/graalvm/default.nix
index ad9fec4f9237..768a318a6d94 100644
--- a/pkgs/development/compilers/graalvm/default.nix
+++ b/pkgs/development/compilers/graalvm/default.nix
@@ -1,4 +1,4 @@
-{ lib, pkgs }:
+{ lib, pkgs, config }:
 
 lib.makeScope pkgs.newScope (self: {
   buildGraalvm = self.callPackage ./community-edition/buildGraalvm.nix;
@@ -20,4 +20,6 @@ lib.makeScope pkgs.newScope (self: {
   graalvm-oracle_23 = self.callPackage ./graalvm-oracle { version = "23"; };
   graalvm-oracle_17 = self.callPackage ./graalvm-oracle { version = "17"; };
   graalvm-oracle = self.graalvm-oracle_23;
+} // lib.optionalAttrs config.allowAliases {
+  graalvm-oracle_22 = throw "GraalVM 22 is EOL, use a newer version instead";
 })

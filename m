From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] graalvmPackages.graalvm-oracle: add autoPatchelfIgnoreMissingDeps
Date: Mon, 07 Jul 2025 03:25:18 +0000
Message-ID: <423088.patch.aabfa7a781b1@nixpkgs.nixlore.dev>
In-Reply-To: <423088@nixpkgs.nixlore.dev>
References: <423088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423088/commits/aabfa7a781b1c36b199fa5bb5f55ffffcc0cfb05
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/graalvm/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/graalvm/default.nix b/pkgs/development/compilers/graalvm/default.nix
index 2deafab3e1f2..18a1f1f784d3 100644
--- a/pkgs/development/compilers/graalvm/default.nix
+++ b/pkgs/development/compilers/graalvm/default.nix
@@ -23,7 +23,11 @@ lib.makeScope pkgs.newScope (
 
     truffleruby = self.callPackage ./community-edition/truffleruby { };
 
-    graalvm-oracle_24 = self.callPackage ./graalvm-oracle { version = "24"; };
+    graalvm-oracle_24 =
+      (self.callPackage ./graalvm-oracle { version = "24"; }).overrideAttrs
+        (oldAttrs: {
+          autoPatchelfIgnoreMissingDeps = [ "libonnxruntime.so.1.18.0" ];
+        });
     graalvm-oracle_21 = self.callPackage ./graalvm-oracle { version = "21"; };
     graalvm-oracle = self.graalvm-oracle_24;
   }

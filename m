From: "Ingo Reitz" <9l@9lo.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coreboot-utils: add attribute to exclude utils
Date: Wed, 20 Nov 2024 10:57:26 +0000
Message-ID: <357530.patch.5743a9985136@nixpkgs.nixlore.dev>
In-Reply-To: <357530@nixpkgs.nixlore.dev>
References: <357530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357530/commits/5743a99851367daef04afa42a6645f63a8aee0ec
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/coreboot-utils/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/coreboot-utils/default.nix b/pkgs/tools/misc/coreboot-utils/default.nix
index 82c0acd63f12..275a25cf7a63 100644
--- a/pkgs/tools/misc/coreboot-utils/default.nix
+++ b/pkgs/tools/misc/coreboot-utils/default.nix
@@ -13,6 +13,7 @@
   gnused,
   file,
   buildEnv,
+  excludeUtils ? [ ],
 }:
 
 let
@@ -189,7 +190,9 @@ utils
   coreboot-utils =
     (buildEnv {
       name = "coreboot-utils-${version}";
-      paths = lib.filter (lib.meta.availableOn stdenv.hostPlatform) (lib.attrValues utils);
+      paths = lib.filter (lib.meta.availableOn stdenv.hostPlatform) (
+        lib.attrValues (builtins.removeAttrs utils excludeUtils)
+      );
       postBuild = "rm -rf $out/sbin";
     })
     // {

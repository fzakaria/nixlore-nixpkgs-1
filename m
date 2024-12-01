From: "blenderfreaky" <blenderfreaky@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/17] adaptivecpp: add update script
Date: Sun, 01 Dec 2024 22:22:48 +0000
Message-ID: <360893.patch.8c8739e51512@nixpkgs.nixlore.dev>
In-Reply-To: <360893@nixpkgs.nixlore.dev>
References: <360893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360893/commits/8c8739e515122396b026fc753ce2870b1166a2ec
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/adaptivecpp/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/compilers/adaptivecpp/default.nix b/pkgs/development/compilers/adaptivecpp/default.nix
index fc8392af3f9b..e6c6b433b644 100644
--- a/pkgs/development/compilers/adaptivecpp/default.nix
+++ b/pkgs/development/compilers/adaptivecpp/default.nix
@@ -18,6 +18,7 @@
   cudaSupport ? config.cudaSupport,
   autoAddDriverRunpath,
   callPackage,
+  nix-update-script,
 }:
 let
   inherit (llvmPackages) stdenv;
@@ -102,6 +103,8 @@ stdenv.mkDerivation (finalAttrs: {
     tests = {
       sycl = callPackage ./tests.nix { };
     };
+
+    updateScript = nix-update-script { };
   };
 
   meta = with lib; {

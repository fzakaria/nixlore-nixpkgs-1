From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] ghostunnel: Fix tests.nixos on Darwin virtualization
Date: Wed, 27 Mar 2024 17:04:31 +0000
Message-ID: <299542.patch.ef1589dc8350@nixpkgs.nixlore.dev>
In-Reply-To: <299542@nixpkgs.nixlore.dev>
References: <299542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299542/commits/ef1589dc835081306e9e736213713f893fc3240f
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/ghostunnel.nix             |  8 ++++++++
 pkgs/by-name/gh/ghostunnel/package.nix | 20 +++++++-------------
 2 files changed, 15 insertions(+), 13 deletions(-)

diff --git a/nixos/tests/ghostunnel.nix b/nixos/tests/ghostunnel.nix
index 4521d97f141c..0022a3eef78d 100644
--- a/nixos/tests/ghostunnel.nix
+++ b/nixos/tests/ghostunnel.nix
@@ -1,6 +1,14 @@
 { hostPkgs, lib, ... }:
 {
+  imports = [
+    ./common/set-package.nix
+  ];
+
   name = "ghostunnel";
+
+  setPackage = pkg: { services.ghostunnel.package = pkg; };
+  defaultPackage = pkgs: pkgs.ghostunnel;
+
   nodes = {
     backend =
       { pkgs, ... }:
diff --git a/pkgs/by-name/gh/ghostunnel/package.nix b/pkgs/by-name/gh/ghostunnel/package.nix
index 95e1d7955b52..38df203506c0 100644
--- a/pkgs/by-name/gh/ghostunnel/package.nix
+++ b/pkgs/by-name/gh/ghostunnel/package.nix
@@ -34,19 +34,13 @@ buildGoModule (finalAttrs: {
   # general wherever they are available.
   checkFlags = [ "-skip=^Test(ImportDelete|Signer|Certificate)(RSA|ECDSA|EC)$" ];
 
-  passthru.tests =
-    let
-      module = {
-        services.ghostunnel.package = finalAttrs.finalPackage;
-      };
-    in
-    {
-      nixos = nixosTests.ghostunnel.extendNixOS { inherit module; };
-      /**
-        does not support overriding yet!
-      */
-      podman = nixosTests.podman-tls-ghostunnel;
-    };
+  passthru.tests = {
+    nixos = nixosTests.ghostunnel.setPackage finalAttrs.finalPackage;
+    /**
+      does not support overriding yet!
+    */
+    podman = nixosTests.podman-tls-ghostunnel;
+  };
 
   meta = {
     description = "TLS proxy with mutual authentication support for securing non-TLS backend applications";

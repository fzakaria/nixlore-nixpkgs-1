From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] ghostunnel.tests.nixos: Support overrideAttrs
Date: Wed, 27 Mar 2024 17:04:28 +0000
Message-ID: <299542.patch.21de28fca0c5@nixpkgs.nixlore.dev>
In-Reply-To: <299542@nixpkgs.nixlore.dev>
References: <299542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299542/commits/21de28fca0c572ffc51d7127f308821f01aa21e2
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with

    (ghostunnel.overrideAttrs { name = "yolotunnel"; }).tests.nixos

and

     nix-store -q --tree

Also it builds just fine, fwiw.
---
 pkgs/by-name/gh/ghostunnel/package.nix | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gh/ghostunnel/package.nix b/pkgs/by-name/gh/ghostunnel/package.nix
index 1791d2f54450..95e1d7955b52 100644
--- a/pkgs/by-name/gh/ghostunnel/package.nix
+++ b/pkgs/by-name/gh/ghostunnel/package.nix
@@ -34,10 +34,19 @@ buildGoModule (finalAttrs: {
   # general wherever they are available.
   checkFlags = [ "-skip=^Test(ImportDelete|Signer|Certificate)(RSA|ECDSA|EC)$" ];
 
-  passthru.tests = {
-    nixos = nixosTests.ghostunnel;
-    podman = nixosTests.podman-tls-ghostunnel;
-  };
+  passthru.tests =
+    let
+      module = {
+        services.ghostunnel.package = finalAttrs.finalPackage;
+      };
+    in
+    {
+      nixos = nixosTests.ghostunnel.extendNixOS { inherit module; };
+      /**
+        does not support overriding yet!
+      */
+      podman = nixosTests.podman-tls-ghostunnel;
+    };
 
   meta = {
     description = "TLS proxy with mutual authentication support for securing non-TLS backend applications";

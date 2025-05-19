From: "JuliusFreudenberger" <julius+git@jfreudenberger.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] teleport: use finalAttrs pattern
Date: Mon, 19 May 2025 02:40:53 +0000
Message-ID: <408582.patch.deac61c2a844@nixpkgs.nixlore.dev>
In-Reply-To: <408582@nixpkgs.nixlore.dev>
References: <408582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408582/commits/deac61c2a844f63ac677e86388d7cf3399f0a34d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit aa50c85761159b7aaaeb1be64a9177fa594f3cdd)
---
 pkgs/servers/teleport/generic.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/servers/teleport/generic.nix b/pkgs/servers/teleport/generic.nix
index d11f45ec7f85..1bcc13f519d3 100644
--- a/pkgs/servers/teleport/generic.nix
+++ b/pkgs/servers/teleport/generic.nix
@@ -39,7 +39,7 @@ let
   pname = "teleport";
   inherit version;
 
-  rdpClient = rustPlatform.buildRustPackage rec {
+  rdpClient = rustPlatform.buildRustPackage (finalAttrs: {
     pname = "teleport-rdpclient";
     useFetchCargoVendor = true;
     inherit cargoHash;
@@ -52,15 +52,15 @@ let
 
     # https://github.com/NixOS/nixpkgs/issues/161570 ,
     # buildRustPackage sets strictDeps = true;
-    nativeCheckInputs = buildInputs;
+    nativeCheckInputs = finalAttrs.buildInputs;
 
     OPENSSL_NO_VENDOR = "1";
 
     postInstall = ''
       mkdir -p $out/include
-      cp ${buildAndTestSubdir}/librdprs.h $out/include/
+      cp ${finalAttrs.buildAndTestSubdir}/librdprs.h $out/include/
     '';
-  };
+  });
 
   webassets = stdenv.mkDerivation {
     pname = "teleport-webassets";
@@ -120,7 +120,7 @@ let
     '';
   };
 in
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   inherit pname src version;
   inherit vendorHash;
   proxyVendor = true;
@@ -208,4 +208,4 @@ buildGoModule rec {
     # which occupies more than 31 bits of address space.
     broken = stdenv.hostPlatform.parsed.cpu.bits < 64;
   };
-}
+})

From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vector: allow customizing Cargo features
Date: Mon, 07 Dec 2026 06:24:25 +0000
Message-ID: <598625.patch.ba8304ee228a@nixpkgs.nixlore.dev>
In-Reply-To: <598625@nixpkgs.nixlore.dev>
References: <598625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598625/commits/ba8304ee228aae1d4da492bd4652d73c52144050
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vector/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ve/vector/package.nix b/pkgs/by-name/ve/vector/package.nix
index 646adc50cae7..c989eb6c674a 100644
--- a/pkgs/by-name/ve/vector/package.nix
+++ b/pkgs/by-name/ve/vector/package.nix
@@ -24,6 +24,9 @@
   darwin,
   versionCheckHook,
   zlib,
+
+  withDefaultFeatures ? true,
+  features ? [ ],
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -80,6 +83,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     zlib
   ];
 
+  buildNoDefaultFeatures = !withDefaultFeatures;
+  buildFeatures = features;
+
   env = {
     # Fix build with gcc 15
     # https://github.com/vectordotdev/vector/issues/22888

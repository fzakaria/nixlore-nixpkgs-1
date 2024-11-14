From: "Jordan Williams" <jordan@jwillikers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] libepoxy: perform more pkg-config validation
Date: Thu, 14 Nov 2024 21:25:55 +0000
Message-ID: <356004.patch.12d19d1245b1@nixpkgs.nixlore.dev>
In-Reply-To: <356004@nixpkgs.nixlore.dev>
References: <356004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356004/commits/12d19d1245b152afa76a3977d343614a3bd9dfdb
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libepoxy/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/libepoxy/default.nix b/pkgs/development/libraries/libepoxy/default.nix
index 0a9a37c3404d..2a3de0566173 100644
--- a/pkgs/development/libraries/libepoxy/default.nix
+++ b/pkgs/development/libraries/libepoxy/default.nix
@@ -14,6 +14,7 @@
   x11Support ? !stdenv.hostPlatform.isDarwin,
   waylandSupport ? stdenv.hostPlatform.isLinux,
   testers,
+  validatePkgConfig,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -59,6 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     utilmacros
     python3
+    validatePkgConfig
   ];
 
   buildInputs =
@@ -89,6 +91,7 @@ stdenv.mkDerivation (finalAttrs: {
   passthru.tests = {
     pkg-config = testers.hasPkgConfigModules {
       package = finalAttrs.finalPackage;
+      versionCheck = true;
     };
   };
 

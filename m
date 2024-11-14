From: "Jordan Williams" <jordan@jwillikers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] libepoxy: add passthru.updateScript
Date: Thu, 14 Nov 2024 21:25:56 +0000
Message-ID: <356004.patch.4961b089687b@nixpkgs.nixlore.dev>
In-Reply-To: <356004@nixpkgs.nixlore.dev>
References: <356004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356004/commits/4961b089687bfc5d46cf1cdf44f0e6c8bee495aa
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libepoxy/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libepoxy/default.nix b/pkgs/development/libraries/libepoxy/default.nix
index 2a3de0566173..4d2ae7b34477 100644
--- a/pkgs/development/libraries/libepoxy/default.nix
+++ b/pkgs/development/libraries/libepoxy/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   meson,
   ninja,
+  nix-update-script,
   pkg-config,
   utilmacros,
   python3,
@@ -88,11 +89,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
-  passthru.tests = {
-    pkg-config = testers.hasPkgConfigModules {
+  passthru = {
+    tests.pkg-config = testers.hasPkgConfigModules {
       package = finalAttrs.finalPackage;
       versionCheck = true;
     };
+    updateScript = nix-update-script { };
   };
 
   meta = {

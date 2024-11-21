From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] samba: add pkgsCross.aarch64-multiplatform.samba to passthru.tests
Date: Thu, 21 Nov 2024 20:38:14 +0000
Message-ID: <357988.patch.53b69fd41c15@nixpkgs.nixlore.dev>
In-Reply-To: <357988@nixpkgs.nixlore.dev>
References: <357988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357988/commits/53b69fd41c15ac2beb548d011ba8d7842ac4f7f4
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/samba/4.x.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/samba/4.x.nix b/pkgs/servers/samba/4.x.nix
index 2f2a2bca21c1..8158c3d2d32b 100644
--- a/pkgs/servers/samba/4.x.nix
+++ b/pkgs/servers/samba/4.x.nix
@@ -36,6 +36,7 @@
 , nixosTests
 , libiconv
 , testers
+, pkgsCross
 
 , enableLDAP ? false, openldap
 , enablePrinting ? false, cups
@@ -249,6 +250,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.tests = {
     samba = nixosTests.samba;
+    cross = pkgsCross.aarch64-multiplatform.samba;
     pkg-config = testers.hasPkgConfigModules {
       package = finalAttrs.finalPackage;
     };

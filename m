From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openexr_3: add libjxl to tests
Date: Thu, 17 Oct 2024 06:54:25 +0000
Message-ID: <349220.patch.bb9674228d0f@nixpkgs.nixlore.dev>
In-Reply-To: <349220@nixpkgs.nixlore.dev>
References: <349220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349220/commits/bb9674228d0f13c1513ab3ca1b13230147085cfd
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would have caught the regression introduced by
6f7657be4c73 ("openexr_3: 3.2.4 -> 3.3.0"), and reverted in the parent
commit.
---
 pkgs/development/libraries/openexr/3.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/openexr/3.nix b/pkgs/development/libraries/openexr/3.nix
index 56562f771698..65666cd7d6f2 100644
--- a/pkgs/development/libraries/openexr/3.nix
+++ b/pkgs/development/libraries/openexr/3.nix
@@ -5,6 +5,7 @@
 , imath
 , libdeflate
 , pkg-config
+, libjxl
 , pkgsCross
 }:
 
@@ -47,6 +48,7 @@ stdenv.mkDerivation rec {
   doCheck = !stdenv.hostPlatform.isAarch32;
 
   passthru.tests = {
+    inherit libjxl;
     musl = pkgsCross.musl64.openexr_3;
   };
 

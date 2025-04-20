From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] SDL2_gfx: enable parallel building
Date: Sun, 20 Apr 2025 08:48:59 +0000
Message-ID: <400295.patch.136eb348f88a@nixpkgs.nixlore.dev>
In-Reply-To: <400295@nixpkgs.nixlore.dev>
References: <400295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400295/commits/136eb348f88aeacc2e47fd3bcfdebd36a6c76609
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/SDL2_gfx/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sd/SDL2_gfx/package.nix b/pkgs/by-name/sd/SDL2_gfx/package.nix
index 5ae903baf1c2..2e88d0f17ed0 100644
--- a/pkgs/by-name/sd/SDL2_gfx/package.nix
+++ b/pkgs/by-name/sd/SDL2_gfx/package.nix
@@ -49,6 +49,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
+  enableParallelBuilding = true;
+
   passthru = {
     tests.pkg-config = testers.hasPkgConfigModules {
       package = finalAttrs.finalPackage;

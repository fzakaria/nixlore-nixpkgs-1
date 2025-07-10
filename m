From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] gpredict: add nix-update-script
Date: Thu, 10 Jul 2025 16:00:36 +0000
Message-ID: <424087.patch.2496c60f41c0@nixpkgs.nixlore.dev>
In-Reply-To: <424087@nixpkgs.nixlore.dev>
References: <424087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424087/commits/2496c60f41c0be76a50e5f4c960b8f5766f76813
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpredict/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/gp/gpredict/package.nix b/pkgs/by-name/gp/gpredict/package.nix
index efefa509f622..b9adf285d466 100644
--- a/pkgs/by-name/gp/gpredict/package.nix
+++ b/pkgs/by-name/gp/gpredict/package.nix
@@ -13,6 +13,7 @@
   gpsd,
   hamlib_4,
   wrapGAppsHook3,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -59,6 +60,8 @@ stdenv.mkDerivation (finalAttrs: {
     hamlib_4
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Real time satellite tracking and orbit prediction";
     mainProgram = "gpredict";

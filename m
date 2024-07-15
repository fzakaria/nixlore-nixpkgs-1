From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] h5utils: remove more 'with lib'
Date: Mon, 15 Jul 2024 13:38:51 +0000
Message-ID: <327372.patch.8f0b09dd0710@nixpkgs.nixlore.dev>
In-Reply-To: <327372@nixpkgs.nixlore.dev>
References: <327372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327372/commits/8f0b09dd0710903e96fb74ee3b4c43f969d9ffef
X-GitHub-Login: mindstorms6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/h5/h5utils/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/h5/h5utils/package.nix b/pkgs/by-name/h5/h5utils/package.nix
index 41f23dda2a42..3c93a3f2a407 100644
--- a/pkgs/by-name/h5/h5utils/package.nix
+++ b/pkgs/by-name/h5/h5utils/package.nix
@@ -38,14 +38,14 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optional (hdf4 != null) hdf4
     ++ lib.optional (libmatheval != null) libmatheval;
 
-  meta = with lib; {
+  meta = {
     description = "Set of utilities for visualization and conversion of scientific data in the free, portable HDF5 format";
     homepage = "https://github.com/stevengj/h5utils";
     changelog = "https://github.com/NanoComp/h5utils/releases/tag/${finalAttrs.version}";
-    license = with licenses; [
+    license = with lib.licenses; [
       mit
       gpl2Plus
     ];
-    maintainers = with maintainers; [ sfrijters ];
+    maintainers = [ lib.maintainers.sfrijters ];
   };
 })

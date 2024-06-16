From: "Anders Hennum" <git@andehen.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Remove postFixup step for aarch
Date: Sun, 16 Jun 2024 17:29:59 +0000
Message-ID: <320328.patch.ab9278f2dfc5@nixpkgs.nixlore.dev>
In-Reply-To: <320328@nixpkgs.nixlore.dev>
References: <320328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320328/commits/ab9278f2dfc514034a73ccf1b3786ff49508e492
X-GitHub-Login: andehen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/snowsql/darwin.nix | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/misc/snowsql/darwin.nix b/pkgs/applications/misc/snowsql/darwin.nix
index 05c2b1c8fcb2..c6c20925dc3f 100644
--- a/pkgs/applications/misc/snowsql/darwin.nix
+++ b/pkgs/applications/misc/snowsql/darwin.nix
@@ -6,7 +6,6 @@
   cpio,
   gzip,
   unar,
-  darwin,
   zlib,
   version,
   meta,
@@ -19,10 +18,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   src = fetchurl {
     url = "https://sfc-repo.snowflakecomputing.com/snowsql/bootstrap/${lib.versions.majorMinor finalAttrs.version}/darwin_${stdenvNoCC.hostPlatform.darwinArch}/snowsql-${finalAttrs.version}-darwin_${stdenvNoCC.hostPlatform.darwinArch}.pkg";
     sha256 =
-      if stdenvNoCC.isAarch64 then
-        "acb2096b87466f0fdbff544d9f64feafc23cbee1bdf963e84b9658511ade9536"
-      else
-        "9727c07fc11b1d8adf4a4eb0b5b996d82cd3d9da191a86f4c7b772726f8e5e92";
+      if stdenvNoCC.isAarch64
+      then "acb2096b87466f0fdbff544d9f64feafc23cbee1bdf963e84b9658511ade9536"
+      else "9727c07fc11b1d8adf4a4eb0b5b996d82cd3d9da191a86f4c7b772726f8e5e92";
   };
 
   nativeBuildInputs = [
@@ -47,9 +45,4 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     mkdir -p $out/bin
     cp -r zipped-content/* $out/bin/
   '';
-
-  postFixup = lib.optionalString stdenvNoCC.isAarch64 ''
-    install_name_tool -change /usr/lib/libSystem.B.dylib ${darwin.Libsystem}/lib/libSystem.B.dylib $out/bin/snowsql
-    install_name_tool -change /usr/lib/libz.1.dylib ${zlib}/lib/libz.1.dylib $out/bin/snowsql
-  '';
 })

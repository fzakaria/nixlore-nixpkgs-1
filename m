From: "Anders Asheim Hennum" <git@andehen.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Switch back to using stdenv for linux
Date: Sun, 16 Jun 2024 17:29:58 +0000
Message-ID: <320328.patch.4846c7a5f20a@nixpkgs.nixlore.dev>
In-Reply-To: <320328@nixpkgs.nixlore.dev>
References: <320328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320328/commits/4846c7a5f20af3bd8b7c52f3db89d5dd2eeed361
X-GitHub-Login: andehen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/snowsql/linux.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/snowsql/linux.nix b/pkgs/applications/misc/snowsql/linux.nix
index d0de5aca55be..654513a3f350 100644
--- a/pkgs/applications/misc/snowsql/linux.nix
+++ b/pkgs/applications/misc/snowsql/linux.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  stdevnNoCC,
+  stdenv,
   fetchurl,
   rpmextract,
   makeWrapper,
@@ -11,7 +11,7 @@
   pname,
   meta,
 }:
-stdevnNoCC.mkDerivation (finalAttrs: {
+stdenv.mkDerivation (finalAttrs: {
   inherit pname version meta;
   src = fetchurl {
     url = "https://sfc-repo.snowflakecomputing.com/snowsql/bootstrap/${lib.versions.majorMinor finalAttrs.version}/linux_x86_64/snowflake-snowsql-${finalAttrs.version}-1.x86_64.rpm";
@@ -46,6 +46,6 @@ stdevnNoCC.mkDerivation (finalAttrs: {
 
   postFixup = ''
     makeWrapper $out/lib/snowsql $out/bin/snowsql \
-      --set LD_LIBRARY_PATH "${libPath}":"$out/lib"
+      --set LD_LIBRARY_PATH "${finalAttrs.libPath}":"$out/lib"
   '';
 })

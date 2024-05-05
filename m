From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] dtv-scan-tables: remove `meta = with lib;`
Date: Sun, 05 May 2024 17:40:26 +0000
Message-ID: <309331.patch.7e4f6f48d2b2@nixpkgs.nixlore.dev>
In-Reply-To: <309331@nixpkgs.nixlore.dev>
References: <309331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309331/commits/7e4f6f48d2b2281c0f46e2dd22f3f6eb68b5da26
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dt/dtv-scan-tables/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dt/dtv-scan-tables/package.nix b/pkgs/by-name/dt/dtv-scan-tables/package.nix
index 2458ea4b663b..ee70a721b882 100644
--- a/pkgs/by-name/dt/dtv-scan-tables/package.nix
+++ b/pkgs/by-name/dt/dtv-scan-tables/package.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   allowedReferences = [ ];
 
-  meta = with lib; {
+  meta = {
     # git repo with current revision is here:
     #downloadPage = "https://git.linuxtv.org/dtv-scan-tables.git";
     # Weekly releases are supposed to be here
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
     # but sometimes they lag behind several weeks or even months.
     description = "Digital TV (DVB) channel/transponder scan tables";
     homepage = "https://www.linuxtv.org/wiki/index.php/Dtv-scan-tables";
-    license = with licenses; [ gpl2Only lgpl21Only ];
+    license = with lib.licenses; [ gpl2Only lgpl21Only ];
     longDescription = ''
       When scanning for dvb channels,
       most applications require an initial set of
@@ -43,6 +43,6 @@ stdenv.mkDerivation (finalAttrs: {
       The package delivers a collection of transponder
       tables ready to be used by software like "dvbv5-scan".
     '';
-    maintainers = with maintainers; [ yarny ];
+    maintainers = with lib.maintainers; [ yarny ];
   };
 })

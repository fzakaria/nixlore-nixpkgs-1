From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] trunk-io: 1.3.2 -> 1.3.4
Date: Sat, 23 Nov 2024 03:31:33 +0000
Message-ID: <358302.patch.92222bebc30c@nixpkgs.nixlore.dev>
In-Reply-To: <358302@nixpkgs.nixlore.dev>
References: <358302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358302/commits/92222bebc30c3cbdf1ae70c6e8dc5eeae8824d03
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trunk-io/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/tr/trunk-io/package.nix b/pkgs/by-name/tr/trunk-io/package.nix
index ab9bb662aace..6e965dc48b1e 100644
--- a/pkgs/by-name/tr/trunk-io/package.nix
+++ b/pkgs/by-name/tr/trunk-io/package.nix
@@ -6,11 +6,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "trunk-io";
-  version = "1.3.2";
+  version = "1.3.4";
 
   src = fetchurl {
     url = "https://trunk.io/releases/launcher/${finalAttrs.version}/trunk";
-    hash = "sha256-zrfnPWHFoFQkVtxPedKrL1Y1xLZSDX3JuF0qgo/hhnE=";
+    hash = "sha256-ifvdjHtjZJ7rFHlBV1e4mJA8BB5ztJt4Ao29ZOyjCHo=";
   };
 
   dontUnpack = true;
@@ -23,11 +23,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.updateScript = ./update.sh;
 
-  meta = with lib; {
+  meta = {
     homepage = "https://trunk.io/";
     description = "Developer experience toolkit used to check, test, merge, and monitor code";
-    license = licenses.unfree;
-    platforms = platforms.linux ++ platforms.darwin;
-    maintainers = with maintainers; [ aaronjheng ];
+    license = lib.licenses.unfree;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    maintainers = with lib.maintainers; [ aaronjheng ];
   };
 })

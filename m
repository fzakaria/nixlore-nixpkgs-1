From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ldid: refactor
Date: Thu, 13 Feb 2025 13:20:33 +0000
Message-ID: <381751.patch.5f99f2bdbbf7@nixpkgs.nixlore.dev>
In-Reply-To: <381751@nixpkgs.nixlore.dev>
References: <381751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381751/commits/5f99f2bdbbf78f8009eed64e551bc9f92a89e32b
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ld/ldid/package.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ld/ldid/package.nix b/pkgs/by-name/ld/ldid/package.nix
index 43b34a567543..5dcd0622db0b 100644
--- a/pkgs/by-name/ld/ldid/package.nix
+++ b/pkgs/by-name/ld/ldid/package.nix
@@ -7,13 +7,13 @@
   openssl,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "ldid";
   version = "2.1.5";
 
   src = fetchgit {
     url = "git://git.saurik.com/ldid.git";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-RM5pU3mrgyvwNfWKNvCT3UYVGKtVhD7ifgp8fq9xXiM=";
   };
 
@@ -48,11 +48,12 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Link Identity Editor";
     homepage = "https://cydia.saurik.com/info/ldid/";
-    maintainers = with maintainers; [ wegank ];
-    platforms = platforms.unix;
-    license = licenses.agpl3Only;
+    license = lib.licenses.agpl3Only;
+    mainProgram = "ldid";
+    maintainers = with lib.maintainers; [ wegank ];
+    platforms = lib.platforms.unix;
   };
-}
+})

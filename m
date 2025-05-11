From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ncftp: remove with lib
Date: Sun, 11 May 2025 04:42:38 +0000
Message-ID: <406064.patch.6505c34bdaaf@nixpkgs.nixlore.dev>
In-Reply-To: <406064@nixpkgs.nixlore.dev>
References: <406064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406064/commits/6505c34bdaafb1a86d9fcf7ba81291b92116c52f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nc/ncftp/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/nc/ncftp/package.nix b/pkgs/by-name/nc/ncftp/package.nix
index 9ed5733d8925..b7d7ed2c27ac 100644
--- a/pkgs/by-name/nc/ncftp/package.nix
+++ b/pkgs/by-name/nc/ncftp/package.nix
@@ -53,12 +53,12 @@ stdenv.mkDerivation (finalAttrs: {
     "--mandir=$(out)/share/man/"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Command line FTP (File Transfer Protocol) client";
     homepage = "https://www.ncftp.com/ncftp/";
-    maintainers = with maintainers; [ bjornfor ];
-    platforms = platforms.unix;
-    license = licenses.clArtistic;
+    maintainers = with lib.maintainers; [ bjornfor ];
+    platforms = lib.platforms.unix;
+    license = lib.licenses.clArtistic;
     mainProgram = "ncftp";
   };
 })

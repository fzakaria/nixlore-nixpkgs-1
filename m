From: "Petr Zahradnik" <junior@zahradnik.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mdk3-master: modernize
Date: Sun, 09 Mar 2025 20:50:03 +0000
Message-ID: <388527.patch.59db8b84a825@nixpkgs.nixlore.dev>
In-Reply-To: <388527@nixpkgs.nixlore.dev>
References: <388527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388527/commits/59db8b84a82564d251bdd9957a2c2af2b8cb702d
X-GitHub-Login: petrzjunior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdk3-master/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/md/mdk3-master/package.nix b/pkgs/by-name/md/mdk3-master/package.nix
index 0dd2ebdbce60..5a9ee6b9ce59 100644
--- a/pkgs/by-name/md/mdk3-master/package.nix
+++ b/pkgs/by-name/md/mdk3-master/package.nix
@@ -5,7 +5,7 @@
   wirelesstools,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "mdk3-master";
   version = "6-unstable-2015-05-24";
 
@@ -29,13 +29,13 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "MDK3 fork able to force reboot Access Points";
     homepage = "https://github.com/charlesxsh/mdk3-master";
-    changelog = "https://github.com/charlesxsh/mdk3-master/blob/${src.rev}/CHANGELOG";
-    license = licenses.gpl2Only;
-    maintainers = with maintainers; [ pinpox ];
+    changelog = "https://github.com/charlesxsh/mdk3-master/blob/${finalAttrs.src.rev}/CHANGELOG";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ pinpox ];
     mainProgram = "mdk3";
-    platforms = platforms.all;
+    platforms = lib.platforms.all;
   };
-}
+})

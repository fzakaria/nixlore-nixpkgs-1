From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] scion: avoid with lib;
Date: Sat, 05 Jul 2025 07:14:30 +0000
Message-ID: <422630.patch.f99d15bc0825@nixpkgs.nixlore.dev>
In-Reply-To: <422630@nixpkgs.nixlore.dev>
References: <422630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422630/commits/f99d15bc0825af73a478e092dabe8610848bf047
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scion/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sc/scion/package.nix b/pkgs/by-name/sc/scion/package.nix
index 622456c8552c..406af5e24d4e 100644
--- a/pkgs/by-name/sc/scion/package.nix
+++ b/pkgs/by-name/sc/scion/package.nix
@@ -43,12 +43,12 @@ buildGoModule (finalAttrs: {
     inherit (nixosTests) scion-freestanding-deployment;
   };
 
-  meta = with lib; {
+  meta = {
     description = "Future Internet architecture utilizing path-aware networking";
     homepage = "https://scion-architecture.net/";
-    platforms = platforms.unix;
-    license = licenses.asl20;
-    maintainers = with maintainers; [
+    platforms = lib.platforms.unix;
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
       sarcasticadmin
       matthewcroughan
     ];

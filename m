From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] radicle-upstream: remove `meta = with lib;`
Date: Mon, 22 Apr 2024 04:58:29 +0000
Message-ID: <305910.patch.8779bd6f7f2e@nixpkgs.nixlore.dev>
In-Reply-To: <305910@nixpkgs.nixlore.dev>
References: <305910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305910/commits/8779bd6f7f2e5e5efeada4beb94d964052296853
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/radicle-upstream/default.nix       | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/version-management/radicle-upstream/default.nix b/pkgs/applications/version-management/radicle-upstream/default.nix
index 7ff9b3b8cdb4..16d4c4022d76 100644
--- a/pkgs/applications/version-management/radicle-upstream/default.nix
+++ b/pkgs/applications/version-management/radicle-upstream/default.nix
@@ -74,13 +74,13 @@ let
     '';
   };
 
-  meta = with lib; {
+  meta = {
     description = "A decentralized app for code collaboration";
     homepage = "https://radicle.xyz/";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ d-xo ];
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ d-xo ];
     platforms = [ "x86_64-linux" "x86_64-darwin" ];
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
 in
 if stdenv.isDarwin

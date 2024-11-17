From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] sydbox: add meta.mainProgram & cleanup meta
Date: Sun, 17 Nov 2024 20:05:23 +0000
Message-ID: <356793.patch.4929c87fed38@nixpkgs.nixlore.dev>
In-Reply-To: <356793@nixpkgs.nixlore.dev>
References: <356793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356793/commits/4929c87fed3885435c076d403a28e7ad43d4ade6
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/sydbox/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sy/sydbox/package.nix b/pkgs/by-name/sy/sydbox/package.nix
index d29fed0acbb2..48c7e215d38d 100644
--- a/pkgs/by-name/sy/sydbox/package.nix
+++ b/pkgs/by-name/sy/sydbox/package.nix
@@ -62,11 +62,13 @@ rustPlatform.buildRustPackage rec {
     make $makeFlags install-{man,vim}
   '';
 
-  meta = with lib; {
-    homepage = "https://sydbox.exherbo.org/";
+  meta = {
     description = "seccomp-based application sandbox";
-    license = licenses.gpl3Plus;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ mvs ];
+    homepage = "https://sydbox.exherbo.org/";
+    changelog = "https://gitlab.exherbo.org/sydbox/sydbox/-/blob/v${version}/ChangeLog.md";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ mvs ];
+    mainProgram = "syd";
+    platforms = lib.platforms.linux;
   };
 }

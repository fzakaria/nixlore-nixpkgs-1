From: "skal" <pascal.massimino@helsing.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] avoid "meta = with lib" pattern
Date: Fri, 21 Feb 2025 15:31:01 +0000
Message-ID: <383974.patch.6f6e48c34751@nixpkgs.nixlore.dev>
In-Reply-To: <383974@nixpkgs.nixlore.dev>
References: <383974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383974/commits/6f6e48c347513895fbbb54b02617b514bfb8f776
X-GitHub-Login: skal-hs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yohann Boniface <edhyjox@gmail.com>
---
 pkgs/by-name/op/openeb/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/op/openeb/package.nix b/pkgs/by-name/op/openeb/package.nix
index be19f44b5d0a..7e773ce7364a 100644
--- a/pkgs/by-name/op/openeb/package.nix
+++ b/pkgs/by-name/op/openeb/package.nix
@@ -49,11 +49,11 @@ stdenv.mkDerivation {
     done
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Open source SDK to create applications leveraging event-based vision hardware equipment";
-    maintainers = with maintainers; [ gebner ];
-    platforms = platforms.unix;
-    license = licenses.asl20;
+    maintainers = with lib.maintainers; [ gebner ];
+    platforms = lib.platforms.unix;
+    license = lib.licenses.asl20;
     homepage = "https://www.prophesee.ai/metavision-sdk-pro/";
   };
 }

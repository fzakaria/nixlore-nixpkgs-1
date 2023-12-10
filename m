From: =?utf-8?q?Markus_L=C3=A4ll?= <markus.l2ll@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] fixup! fixup! Add package simplex-chat
Date: Sun, 10 Dec 2023 01:04:49 +0000
Message-ID: <273238.patch.4ce565a17365@nixpkgs.nixlore.dev>
In-Reply-To: <273238@nixpkgs.nixlore.dev>
References: <273238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273238/commits/4ce565a17365d82e6a9c1c7470bc2c86f58acbc7
X-GitHub-Login: eyeinsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simplex-chat/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/si/simplex-chat/package.nix b/pkgs/by-name/si/simplex-chat/package.nix
index 1a5a3ac5f6dd..7236a4f64ca9 100644
--- a/pkgs/by-name/si/simplex-chat/package.nix
+++ b/pkgs/by-name/si/simplex-chat/package.nix
@@ -53,13 +53,13 @@ let
 
   hp = pkgs.haskell.packages."${compiler}".extend haskellOverrides;
 
-  meta = with lib; {
+  meta = {
     mainProgram = "simplex-chat";
     homepage = "https://simplex.chat";
     description = "Command line version of SimpleX Chat.";
-    platforms = platforms.unix;
-    license = licenses.agpl3;
-    maintainers = [ maintainers.eyeinsky ];
+    license = lib.licenses.agpl3;
+    maintainers = [ lib.maintainers.eyeinsky ];
+    platforms = [ "x86_64-linux" ];
   };
 
-in hlib.doJailbreak hp.simplex-chat
+in (hlib.doJailbreak hp.simplex-chat) // { inherit meta; }

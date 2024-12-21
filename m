From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libu2f-server: fix cross compilation, set strictDeps
Date: Sat, 21 Dec 2024 17:10:27 +0000
Message-ID: <367162.patch.632e1284777e@nixpkgs.nixlore.dev>
In-Reply-To: <367162@nixpkgs.nixlore.dev>
References: <367162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367162/commits/632e1284777e56d3dae084a8e207b6a393e68b14
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libu2f-server/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libu2f-server/package.nix b/pkgs/by-name/li/libu2f-server/package.nix
index ae8a05ea00b6..cb340a6a0e14 100644
--- a/pkgs/by-name/li/libu2f-server/package.nix
+++ b/pkgs/by-name/li/libu2f-server/package.nix
@@ -30,15 +30,20 @@ stdenv.mkDerivation rec {
     })
   ];
 
-  nativeBuildInputs = [ pkg-config ];
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    gengetopt
+    help2man
+    pkg-config
+    which
+  ];
+
   buildInputs = [
     json_c
     openssl
     check
     file
-    help2man
-    which
-    gengetopt
   ];
 
   meta = with lib; {

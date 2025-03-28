From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xprompt: fix build with gcc 14
Date: Fri, 28 Mar 2025 15:28:41 +0000
Message-ID: <394030.patch.c313dc0e7e83@nixpkgs.nixlore.dev>
In-Reply-To: <394030@nixpkgs.nixlore.dev>
References: <394030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394030/commits/c313dc0e7e83901046fd24b6ca3155641633d288
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xp/xprompt/package.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/xp/xprompt/package.nix b/pkgs/by-name/xp/xprompt/package.nix
index bbab28e66c8e..1d787c2df31b 100644
--- a/pkgs/by-name/xp/xprompt/package.nix
+++ b/pkgs/by-name/xp/xprompt/package.nix
@@ -30,11 +30,16 @@ stdenv.mkDerivation rec {
   ];
 
   postPatch =
-    let
-      configFile =
-        if lib.isDerivation conf || builtins.isPath conf then conf else writeText "config.h" conf;
-    in
-    lib.optionalString (conf != null) "cp ${configFile} config.h";
+    ''
+      sed -i "8i #include <time.h>" xprompt.c
+    ''
+    + (
+      let
+        configFile =
+          if lib.isDerivation conf || builtins.isPath conf then conf else writeText "config.h" conf;
+      in
+      lib.optionalString (conf != null) "cp ${configFile} config.h"
+    );
 
   makeFlags = [
     "CC:=$(CC)"

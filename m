From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 056/100] luajit_2_0: remove with lib statement
Date: Fri, 16 Aug 2024 21:29:44 +0000
Message-ID: <335232.patch.ce3cb3730a5c@nixpkgs.nixlore.dev>
In-Reply-To: <335232@nixpkgs.nixlore.dev>
References: <335232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335232/commits/ce3cb3730a5c9027754a6a113202ec9fd7bef20d
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/luajit/2.0.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/luajit/2.0.nix b/pkgs/development/interpreters/luajit/2.0.nix
index 9ad3099143c8..c70b6809d1df 100644
--- a/pkgs/development/interpreters/luajit/2.0.nix
+++ b/pkgs/development/interpreters/luajit/2.0.nix
@@ -14,8 +14,8 @@ callPackage ./default.nix {
 
   extraMeta = {
     # this isn't precise but it at least stops the useless Hydra build
-    platforms = with lib; filter (p: !hasPrefix "aarch64-" p)
-      (platforms.linux ++ platforms.darwin);
+    platforms = lib.filter (p: !lib.hasPrefix "aarch64-" p)
+      (lib.platforms.linux ++ lib.platforms.darwin);
   };
   inherit self passthruFun;
 }

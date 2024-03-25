From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] Avoid top-level `with ...;` in pkgs/development/haskell-modules/configuration-ghcjs.nix
Date: Mon, 25 Mar 2024 21:11:09 +0000
Message-ID: <299015.patch.d3ed3ca8a8c5@nixpkgs.nixlore.dev>
In-Reply-To: <299015@nixpkgs.nixlore.dev>
References: <299015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299015/commits/d3ed3ca8a8c567e76f0994211863d819b3affc4c
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-ghcjs-8.x.nix        | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghcjs-8.x.nix b/pkgs/development/haskell-modules/configuration-ghcjs-8.x.nix
index 3f6e399f795b..755915ddc647 100644
--- a/pkgs/development/haskell-modules/configuration-ghcjs-8.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghcjs-8.x.nix
@@ -7,9 +7,15 @@
 let
   removeLibraryHaskellDepends = pnames: depends:
     builtins.filter (e: !(builtins.elem (e.pname or "") pnames)) depends;
-in
 
-with haskellLib;
+  inherit (haskellLib)
+    appendPatch
+    doJailbreak
+    dontCheck
+    markUnbroken
+    overrideCabal
+    ;
+in
 
 self: super:
 

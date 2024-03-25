From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] Avoid top-level `with ...;` in pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix
Date: Mon, 25 Mar 2024 21:11:05 +0000
Message-ID: <299015.patch.688081041ab0@nixpkgs.nixlore.dev>
In-Reply-To: <299015@nixpkgs.nixlore.dev>
References: <299015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299015/commits/688081041ab009746c4fd2955105984558288aae
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-ghc-9.2.x.nix  | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix
index 2da13fccb708..0ebaaee98ca2 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix
@@ -1,10 +1,22 @@
 { pkgs, haskellLib }:
 
-with haskellLib;
-
 let
   inherit (pkgs.stdenv.hostPlatform) isDarwin;
   inherit (pkgs) lib;
+
+  inherit (haskellLib)
+    addBuildDepends
+    appendConfigureFlags
+    disableCabalFlag
+    doDistribute
+    doJailbreak
+    dontCheck
+    dontDistribute
+    enableCabalFlag
+    markBroken
+    overrideCabal
+    unmarkBroken
+    ;
 in
 
 self: super: {

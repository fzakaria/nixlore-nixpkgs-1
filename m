From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] Avoid top-level `with ...;` in pkgs/development/haskell-modules/configuration-arm.nix
Date: Mon, 25 Mar 2024 21:10:59 +0000
Message-ID: <299015.patch.fe8d85587d2b@nixpkgs.nixlore.dev>
In-Reply-To: <299015@nixpkgs.nixlore.dev>
References: <299015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299015/commits/fe8d85587d2ba4e04d82bc0795eaa97a575efc26
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-arm.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-arm.nix b/pkgs/development/haskell-modules/configuration-arm.nix
index 2f4e085855a4..3128bbccec3a 100644
--- a/pkgs/development/haskell-modules/configuration-arm.nix
+++ b/pkgs/development/haskell-modules/configuration-arm.nix
@@ -23,9 +23,15 @@
 
 let
   inherit (pkgs) lib;
-in
 
-with haskellLib;
+  inherit (haskellLib)
+    doDistribute
+    dontCheck
+    dontHaddock
+    overrideCabal
+    triggerRebuild
+    ;
+in
 
 self: super: {
   # COMMON ARM OVERRIDES

From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] Avoid top-level `with ...;` in pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
Date: Mon, 25 Mar 2024 21:11:06 +0000
Message-ID: <299015.patch.3ef1a10b3e61@nixpkgs.nixlore.dev>
In-Reply-To: <299015@nixpkgs.nixlore.dev>
References: <299015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299015/commits/3ef1a10b3e61729fba80ad8af3af37d69d95ef24
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-ghc-9.4.x.nix      | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
index 9969456cee09..a857a268d4fc 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
@@ -6,9 +6,17 @@ let
     if builtins.compareVersions pkg.version ver <= 0 then act
     else
       builtins.throw "Check if '${msg}' was resolved in ${pkg.pname} ${pkg.version} and update or remove this";
-in
 
-with haskellLib;
+  inherit (haskellLib)
+    addBuildDepends
+    allowInconsistentDependencies
+    doDistribute
+    doJailbreak
+    dontCheck
+    dontHaddock
+    overrideCabal
+    ;
+in
 self: super: let
   jailbreakForCurrentVersion = p: v: checkAgainAfter p v "bad bounds" (doJailbreak p);
 in {

From: "Marc Scholten" <marc@digitallyinduced.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell.packages.haskell-language-server: unbreak
Date: Thu, 07 Nov 2024 19:40:18 +0000
Message-ID: <354305.patch.cc9767e9df04@nixpkgs.nixlore.dev>
In-Reply-To: <354305@nixpkgs.nixlore.dev>
References: <354305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354305/commits/cc9767e9df04e087962003012009af4d95d50d4a
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/haskell-modules/configuration-common.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index bd174babd549..007213a6b251 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -102,7 +102,14 @@ self: super: {
   #######################################
 
   # All jailbreaks in this section due to: https://github.com/haskell/haskell-language-server/pull/4316#discussion_r1667684895
-  haskell-language-server = doJailbreak (dontCheck (super.haskell-language-server.overrideScope (lself: lsuper: {
+  haskell-language-server =
+    let
+      patchedHls = appendPatch (pkgs.fetchpatch {
+        url = "https://github.com/haskell/haskell-language-server/commit/6d0a6f220226fe6c1cb5b6533177deb55e755b0b.patch";
+        sha256 = "sha256-pmwccv5kKYB3K6rmetz8uxdXQaiDZfQXaYyRR5ZgBxk";
+      }) super.haskell-language-server;
+    in
+      doJailbreak (dontCheck (patchedHls.overrideScope (lself: lsuper: {
     # For most ghc versions, we overrideScope Cabal in the configuration-ghc-???.nix,
     # because some packages, like ormolu, need a newer Cabal version.
     # ghc-paths is special because it depends on Cabal for building

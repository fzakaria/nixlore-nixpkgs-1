From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/54] haskellPackages.ghcide: allow building with hie-bios >= 0.15
Date: Mon, 05 May 2025 12:40:44 +0000
Message-ID: <404362.patch.10180ce6c8f5@nixpkgs.nixlore.dev>
In-Reply-To: <404362@nixpkgs.nixlore.dev>
References: <404362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404362/commits/10180ce6c8f54b5dfd0d1a7c7456fb0fbc5acf5f
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix         | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 3e7a8643e395..e17de6317518 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -205,6 +205,18 @@ self: super:
     disableCabalFlag "auto" super.ghc-lib-parser-ex
   );
 
+  # Support hie-bios >= 0.15 (unreleased to hackage)
+  ghcide = appendPatch (pkgs.fetchpatch2 {
+    name = "ghcide-hie-bios-0.15.patch";
+    url = "https://github.com/haskell/haskell-language-server/commit/eb06c6f6ad7d7fcc29ff4b62f679f428897147f8.patch";
+    sha256 = "0im3mf71chsgk787lz942c8zlmq00gfsd5rclprlsncg0zli1whq";
+    includes = [
+      "ghcide.cabal"
+      "**/Diagnostics.hs"
+    ];
+    stripLen = 1;
+  }) super.ghcide;
+
   ###########################################
   ### END HASKELL-LANGUAGE-SERVER SECTION ###
   ###########################################

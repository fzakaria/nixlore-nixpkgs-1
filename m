From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/54] haskell.packages.ghc9102.ghcide: patch for changed ghci interface
Date: Mon, 05 May 2025 12:41:05 +0000
Message-ID: <404362.patch.09317d97fd05@nixpkgs.nixlore.dev>
In-Reply-To: <404362@nixpkgs.nixlore.dev>
References: <404362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404362/commits/09317d97fd052c431027a009d4b425a69c0434b2
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix  | 31 ++++++++++++-------
 1 file changed, 20 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index dd4378a8bd39..2321fdd060e6 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -203,17 +203,26 @@ self: super:
     disableCabalFlag "auto" super.ghc-lib-parser-ex
   );
 
-  # Support hie-bios >= 0.15 (unreleased to hackage)
-  ghcide = appendPatch (pkgs.fetchpatch2 {
-    name = "ghcide-hie-bios-0.15.patch";
-    url = "https://github.com/haskell/haskell-language-server/commit/eb06c6f6ad7d7fcc29ff4b62f679f428897147f8.patch";
-    sha256 = "0im3mf71chsgk787lz942c8zlmq00gfsd5rclprlsncg0zli1whq";
-    includes = [
-      "ghcide.cabal"
-      "**/Diagnostics.hs"
-    ];
-    stripLen = 1;
-  }) super.ghcide;
+  ghcide = appendPatches [
+    # Support ghc == 9.10.2
+    (pkgs.fetchpatch2 {
+      name = "ghcide-ghc-9.10.2.patch";
+      url = "https://github.com/haskell/haskell-language-server/commit/fb17921128bd56ba74872cae9539767e63b9fd79.patch";
+      sha256 = "161kcpfnv3q0n1fgsc0rx2v1rqf16g3pnjqabayym47yg2kp1qiv";
+      stripLen = 1;
+    })
+    # Support hie-bios >= 0.15 (unreleased to hackage)
+    (pkgs.fetchpatch2 {
+      name = "ghcide-hie-bios-0.15.patch";
+      url = "https://github.com/haskell/haskell-language-server/commit/eb06c6f6ad7d7fcc29ff4b62f679f428897147f8.patch";
+      sha256 = "0im3mf71chsgk787lz942c8zlmq00gfsd5rclprlsncg0zli1whq";
+      includes = [
+        "ghcide.cabal"
+        "**/Diagnostics.hs"
+      ];
+      stripLen = 1;
+    })
+  ] super.ghcide;
 
   ###########################################
   ### END HASKELL-LANGUAGE-SERVER SECTION ###

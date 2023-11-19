From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] changelog-d: Add shell completions
Date: Sun, 19 Nov 2023 20:49:54 +0000
Message-ID: <268578.patch.27b221632df2@nixpkgs.nixlore.dev>
In-Reply-To: <268578@nixpkgs.nixlore.dev>
References: <268578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268578/commits/27b221632df2ca284eead20401c3788e093070c7
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9f4a3df2e739c43e116a5f37eab86d7b211111da)
---
 pkgs/by-name/ch/changelog-d/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ch/changelog-d/package.nix b/pkgs/by-name/ch/changelog-d/package.nix
index 2bccb02a2eb2..10d4ad1ae355 100644
--- a/pkgs/by-name/ch/changelog-d/package.nix
+++ b/pkgs/by-name/ch/changelog-d/package.nix
@@ -8,7 +8,13 @@
 let
   hsPkg = haskellPackages.changelog-d;
 
-  haskellModifications = haskell.lib.justStaticExecutables;
+  addCompletions = haskellPackages.generateOptparseApplicativeCompletions ["changelog-d"];
+
+  haskellModifications =
+    lib.flip lib.pipe [
+      addCompletions
+      haskell.lib.justStaticExecutables
+    ];
 
   mkDerivationOverrides = finalAttrs: oldAttrs: {
 

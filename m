From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] update-nix-fetchgit: patch for GHC >= 9.8
Date: Sun, 05 Jan 2025 01:30:50 +0000
Message-ID: <371032.patch.4165a4548099@nixpkgs.nixlore.dev>
In-Reply-To: <371032@nixpkgs.nixlore.dev>
References: <371032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371032/commits/4165a45480994c18dcd3b15061fe126408f632ac
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix   | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 64eff372d304..122ac65b38fc 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1675,11 +1675,19 @@ self: super: {
       }))
       (addTestToolDepends deps)
       # Patch for hnix compat.
-      (appendPatch (fetchpatch {
-        url = "https://github.com/expipiplus1/update-nix-fetchgit/commit/dfa34f9823e282aa8c5a1b8bc95ad8def0e8d455.patch";
-        sha256 = "sha256-yBjn1gVihVTlLewKgJc2I9gEj8ViNBAmw0bcsb5rh1A=";
-        excludes = [ "cabal.project" ];
-      }))
+      (appendPatches [
+        (fetchpatch {
+          url = "https://github.com/expipiplus1/update-nix-fetchgit/commit/dfa34f9823e282aa8c5a1b8bc95ad8def0e8d455.patch";
+          sha256 = "sha256-yBjn1gVihVTlLewKgJc2I9gEj8ViNBAmw0bcsb5rh1A=";
+          excludes = [ "cabal.project" ];
+        })
+        # Fix for GHC >= 9.8
+        (fetchpatch {
+          name = "update-nix-fetchgit-base-4.19.patch";
+          url = "https://github.com/expipiplus1/update-nix-fetchgit/commit/384d2e259738abf94f5a20717b12648996cf24e2.patch";
+          sha256 = "11489rpxrrz98f7d3j9mz6npgfg0zp005pghxv9c86rkyg5b10d5";
+        })
+      ])
     ];
 
   # Raise version bounds: https://github.com/idontgetoutmuch/binary-low-level/pull/16

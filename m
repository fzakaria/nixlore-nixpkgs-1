From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] treefmt: improve how doc-comments render in the manual
Date: Mon, 19 May 2025 21:32:11 +0000
Message-ID: <408871.patch.e737d46137d2@nixpkgs.nixlore.dev>
In-Reply-To: <408871@nixpkgs.nixlore.dev>
References: <408871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408871/commits/e737d46137d291c88adb425183ee2f9897b6b999
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Use internal links for other manual sections
2. Fix definition-list syntax

Currently, `:doc` doesn't support rendering clickable links anyway, so
we don't loose much by having relative links.
---
 pkgs/by-name/tr/treefmt/lib.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/tr/treefmt/lib.nix b/pkgs/by-name/tr/treefmt/lib.nix
index c5eb56d3c138..a38fb5354bca 100644
--- a/pkgs/by-name/tr/treefmt/lib.nix
+++ b/pkgs/by-name/tr/treefmt/lib.nix
@@ -15,9 +15,8 @@
 
     # Inputs
 
-    : A treefmt module. See [options reference].
-
-    [options reference]: https://nixos.org/manual/nixpkgs/unstable#sec-treefmt-options-reference
+    `module`
+    : A treefmt module. See [options reference](#sec-treefmt-options-reference).
   */
   evalConfig =
     module:
@@ -49,9 +48,8 @@
 
     # Inputs
 
-    : A treefmt module. See [options reference].
-
-    [options reference]: https://nixos.org/manual/nixpkgs/unstable#sec-treefmt-options-reference
+    `module`
+    : A treefmt module. See [options reference](#sec-treefmt-options-reference).
   */
   withConfig =
     module:
@@ -75,7 +73,8 @@
     # Inputs
 
     `settings`
-    : A settings module, used to build a treefmt config file
+    : A settings module, used to build a treefmt config file.
+      See [`settings` option reference](#opt-treefmt-settings).
   */
   buildConfig =
     module:

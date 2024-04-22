From: "stuebinm" <stuebinm@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lib.trivial: guard NIX_ABORT_ON_WARN deprecation behind 24.05 release
Date: Mon, 22 Apr 2024 15:19:04 +0000
Message-ID: <306026.patch.7edb2fc1d90c@nixpkgs.nixlore.dev>
In-Reply-To: <306026@nixpkgs.nixlore.dev>
References: <306026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306026/commits/7edb2fc1d90c740974654e991f102b8ca0b4333f
X-GitHub-Login: stuebinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As by https://github.com/NixOS/nixpkgs/pull/306026#discussion_r1575142368

This has to temporarily move oldestSupportedRelease up outside the main
attribute set so that it can be used before lib.trivial itself is defined.
---
 lib/trivial.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/lib/trivial.nix b/lib/trivial.nix
index e5c6963f1df7..dc0f4ed4c84f 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -19,12 +19,16 @@ let
   # uses of this variable would immediately result in an unrecoverable
   # error where there should be a deprecation warning.
   printDeprecationWarning =
-    if builtins.getEnv "NIX_ABORT_ON_WARN" != "" then
+    if 2405 <= oldestSupportedRelease && builtins.getEnv "NIX_ABORT_ON_WARN" != "" then
       builtins.trace
         "[1;31mwarning: NIX_ABORT_ON_WARN has been renamed to NIXPKGS_ABORT_ON_WARN. NIX_ABORT_ON_WARN is still honored, but deprecated and will be removed from nixpkgs after the 24.11 release.[0m"
     else
       a: a;
 
+  # Temporarily moved here to prevent lib.trivial from referencing itself.
+  # See the `inherit oldestSupportedRelease' further down.
+  oldestSupportedRelease = 2311;
+
 in printDeprecationWarning {
 
   ## Simple (higher order) functions
@@ -390,9 +394,8 @@ in printDeprecationWarning {
     This release number allows deprecation warnings to be implemented such that
     they take effect as soon as the oldest release reaches end of life.
   */
-  oldestSupportedRelease =
     # Update on master only. Do not backport.
-    2311;
+  inherit oldestSupportedRelease;
 
   /**
     Whether a feature is supported in all supported releases (at the time of

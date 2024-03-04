From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] make-derivation: Create a singleton for internal validation valid case
Date: Mon, 04 Mar 2024 04:08:46 +0000
Message-ID: <293169.patch.b8ff7072eeab@nixpkgs.nixlore.dev>
In-Reply-To: <293169@nixpkgs.nixlore.dev>
References: <293169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293169/commits/b8ff7072eeab75027e1366f55ddd4afe5347dfaa
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By far the most common case is the valid case. We can return the same valid attrset for all valid checks.
---
 pkgs/stdenv/generic/check-meta.nix | 27 ++++++++++++++++++++-------
 1 file changed, 20 insertions(+), 7 deletions(-)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 63c853e3dc31..c5d992b00d50 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -382,7 +382,18 @@ let
   # reason is one of "unfree", "blocklisted", "broken", "insecure", ...
   # !!! reason strings are hardcoded into OfBorg, make sure to keep them in sync
   # Along with a boolean flag for each reason
-  checkValidity = attrs:
+  checkValidity =
+    let
+      # Return singleton for the common (valid) case
+      validityValid = {
+        valid = "yes";
+        # Prepopulate handled field so we don't have to calculate it again in assertValidity.
+        handled = true;
+      };
+
+      validityNoMaintainer = { valid = "warn"; reason = "maintainerless"; errormsg = "has no maintainers"; };
+    in
+    attrs:
     # Check meta attribute types first, to make sure it is always called even when there are other issues
     # Note that this is not a full type check and functions below still need to by careful about their inputs!
     let res = checkMeta (attrs.meta or {}); in if res != [] then
@@ -427,10 +438,9 @@ let
 
     # --- warnings ---
     # Please also update the type in /pkgs/top-level/config.nix alongside this.
-    else if hasNoMaintainers attrs then
-      { valid = "warn"; reason = "maintainerless"; errormsg = "has no maintainers"; }
+    else if hasNoMaintainers attrs then validityNoMaintainer
     # -----
-    else { valid = "yes"; });
+    else validityValid);
 
 
   # The meta attribute is passed in the resulting attribute set,
@@ -482,9 +492,12 @@ let
     };
 
   assertValidity = { meta, attrs }: let
-      validity = checkValidity attrs;
-      inherit (validity) valid;
-  in validity // {
+    validity = checkValidity attrs;
+    inherit (validity) valid;
+  in
+    # The valid == "yes" case returns an attrset with handled already set.
+    if valid == "yes" then validity
+    else validity // {
       # Throw an error if trying to evaluate a non-valid derivation
       # or, alternatively, just output a warning message.
       handled =

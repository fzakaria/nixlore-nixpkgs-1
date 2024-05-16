From: "Johannes Kirschbauer" <hsjobeki+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Thu, 16 May 2024 14:09:16 +0000
Message-ID: <312217.patch.7f38a9ce115a@nixpkgs.nixlore.dev>
In-Reply-To: <312217@nixpkgs.nixlore.dev>
References: <312217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312217/commits/7f38a9ce115a87e42ac7f8afc3bd857801e26139
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Daniel Sidhion <DanielSidhion@users.noreply.github.com>
---
 lib/derivations.nix | 32 ++++++++++++++++----------------
 1 file changed, 16 insertions(+), 16 deletions(-)

diff --git a/lib/derivations.nix b/lib/derivations.nix
index 79e896e012c3..9c3c4639a268 100644
--- a/lib/derivations.nix
+++ b/lib/derivations.nix
@@ -61,31 +61,31 @@ in
         (lazyDerivation { inherit derivation }).passthru
 
         (lazyDerivation { inherit derivation }).pythonPath
+
     # Inputs
 
-    structured function argument
+    Takes an attribute set with the following attributes
 
-    : derivation
-      : The derivation to be wrapped.
+    `derivation`
+    : The derivation to be wrapped.
 
-    : meta
-      : Optional meta attribute.
+    `meta`
+    : Optional meta attribute.
 
-        While this function is primarily about derivations, it can improve
-        the `meta` package attribute, which is usually specified through
-        `mkDerivation`.
+      While this function is primarily about derivations, it can improve
+      the `meta` package attribute, which is usually specified through
+      `mkDerivation`.
 
-    : passthru
-      : Optional list of assumed outputs. Default: ["out"]
+    `passthru`
+    : Optional extra values to add to the returned attrset.
 
-        This must match the set of outputs that the returned derivation has.
-        You must use this when the derivation has multiple outputs.
+      This can be used for adding package attributes, such as `tests`.
 
-    : outputs
-      : Optional list of assumed outputs. Default: ["out"]
+    `outputs`
+    : Optional list of assumed outputs. Default: ["out"]
 
-        This must match the set of outputs that the returned derivation has.
-        You must use this when the derivation has multiple outputs.
+      This must match the set of outputs that the returned derivation has.
+      You must use this when the derivation has multiple outputs.
   */
   lazyDerivation =
     args@{

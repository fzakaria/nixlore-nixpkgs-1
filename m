From: "stuebinm" <stuebinm@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lib.trivial: rename NIX_ABORT_ON_WARN to NIXPKGS_ABORT_ON_WARN
Date: Mon, 22 Apr 2024 15:19:02 +0000
Message-ID: <306026.patch.5cc4edc985b0@nixpkgs.nixlore.dev>
In-Reply-To: <306026@nixpkgs.nixlore.dev>
References: <306026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306026/commits/5cc4edc985b05919f81cda6006328869ba0ae95f
X-GitHub-Login: stuebinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this makes it consistent with other environment variables read by
nixpkgs to configure its behaviour. The previous naming appeared to
suggest that the variable is read by Nix itself, which it is not. This
is especially a source of confusion when used together with Nix's pure
evaluation mode, in which case setting the variable has no effect.

The old NIX_ABORT_ON_WARN is still honoured, but produces a deprecation
warning. This warning's check is added as a wrapper to the entire
lib.trivial attrset, as it should be checked (and, if necessary,
printed) regardless of whether or not a use of lib.warn is encountered,
but whenever the lib.warn function is available (i.e. whenever lib
itself is evaluated), so that users of NIX_ABORT_ON_WARN will see it
even if their code does not currently produce any warnings. Likewise,
this means that the warning does not actually abort evaluation, as
otherwise downstream users of NIX_ABORT_ON_WARN would be immediately
presented with an unrecoverable error.
---
 lib/trivial.nix | 21 ++++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/lib/trivial.nix b/lib/trivial.nix
index 5b7a1ee30f7a..e5c6963f1df7 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -12,7 +12,20 @@ let
     version
     versionSuffix
     warn;
-in {
+
+  # We have to use builtins here in place of lib.warn, as otherwise its
+  # definition would depend on itself. Further, we do not want this to
+  # actually abort even if NIX_ABORT_ON_WARN is set, as otherwise legacy
+  # uses of this variable would immediately result in an unrecoverable
+  # error where there should be a deprecation warning.
+  printDeprecationWarning =
+    if builtins.getEnv "NIX_ABORT_ON_WARN" != "" then
+      builtins.trace
+        "[1;31mwarning: NIX_ABORT_ON_WARN has been renamed to NIXPKGS_ABORT_ON_WARN. NIX_ABORT_ON_WARN is still honored, but deprecated and will be removed from nixpkgs after the 24.11 release.[0m"
+    else
+      a: a;
+
+in printDeprecationWarning {
 
   ## Simple (higher order) functions
 
@@ -698,8 +711,10 @@ in {
     ```
   */
   warn =
-    if lib.elem (builtins.getEnv "NIX_ABORT_ON_WARN") ["1" "true" "yes"]
-    then msg: builtins.trace "[1;31mwarning: ${msg}[0m" (abort "NIX_ABORT_ON_WARN=true; warnings are treated as unrecoverable errors.")
+    if lib.elem (builtins.getEnv "NIXPKGS_ABORT_ON_WARN") [ "1" "true" "yes" ]
+    # this latter clause is deprecated. When removing, also remove printDeprecationWarning above.
+    || lib.elem (builtins.getEnv "NIX_ABORT_ON_WARN") [ "1" "true" "yes" ]
+    then msg: builtins.trace "[1;31mwarning: ${msg}[0m" (abort "NIXPKGS_ABORT_ON_WARN=true; warnings are treated as unrecoverable errors.")
     else msg: builtins.trace "[1;31mwarning: ${msg}[0m";
 
   /**

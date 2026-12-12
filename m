From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3: omit debug info in stripped Darwin LTO builds
Date: Sat, 12 Dec 2026 03:41:55 +0000
Message-ID: <601154.patch.4af373f2af64@nixpkgs.nixlore.dev>
In-Reply-To: <601154@nixpkgs.nixlore.dev>
References: <601154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601154/commits/4af373f2af64050a32fb515d05b5936916684682
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex-6.3-Astra high
---
 .../interpreters/python/cpython/default.nix           | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index 80a24733a7c4..dd8f1a3150cd 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -152,6 +152,8 @@ let
 
   tzdataSupport = !withMinimalDeps && tzdata != null && passthru.pythonAtLeast "3.9";
 
+  isStripped = attrs: !enableDebug && !(attrs.dontStrip or false) && !(attrs.dontStripHost or false);
+
   passthru =
     let
       # Memoization of the splices to avoid re-evaluating this function for all combinations of splices e.g.
@@ -597,6 +599,15 @@ stdenv.mkDerivation (finalAttrs: {
     # Ensure that modern platform features are enabled on Darwin in spite of having no version suffix.
     sed -E -i -e 's|Darwin/\[12\]\[0-9\]\.\*|Darwin/*|' configure
   ''
+  +
+    optionalString
+      (stdenv.hostPlatform.isDarwin && stdenv.cc.isClang && enableLTO && isStripped finalAttrs)
+      ''
+        # llvm-strip cannot strip debug info from the bitcode in libpython.a.
+        # https://github.com/llvm/llvm-project/issues/42035
+        # Override CPython's -g so header paths don't retain the SDK and compiler.
+        export NIX_CFLAGS_COMPILE+=" -g0"
+      ''
   + optionalString (pythonAtLeast "3.11" && pythonOlder "3.16") ''
     # Also override the auto-detection in `configure`.
     substituteInPlace configure \

From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/16] ruby: remove bintools reference
Date: Sun, 26 May 2024 19:09:46 +0000
Message-ID: <314920.patch.4408cda465d0@nixpkgs.nixlore.dev>
In-Reply-To: <314920@nixpkgs.nixlore.dev>
References: <314920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314920/commits/4408cda465d09c3efa5b0fde5cdcae21667317e3
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/interpreters/ruby/default.nix | 29 ++++++++++---------
 1 file changed, 15 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
index 596c778c0ff5..1c3a7cd38a23 100644
--- a/pkgs/development/interpreters/ruby/default.nix
+++ b/pkgs/development/interpreters/ruby/default.nix
@@ -192,18 +192,14 @@ let
           sed -i '/^  CONFIG\["\(BASERUBY\|SHELL\|GREP\|EGREP\|MKDIR_P\|MAKEDIRS\|INSTALL\)"\]/d' $rbConfig
           # Remove unnecessary groff reference from runtime closure, since it's big
           sed -i '/NROFF/d' $rbConfig
-          ${
-            lib.optionalString (!jitSupport) ''
-              # Get rid of the CC runtime dependency
-              remove-references-to \
-                -t ${stdenv.cc} \
-                $out/lib/libruby*
-              remove-references-to \
-                -t ${stdenv.cc} \
-                $rbConfig
-              sed -i '/CC_VERSION_MESSAGE/d' $rbConfig
-            ''
-          }
+        '' + lib.optionalString (!jitSupport) ''
+          # Get rid of the CC runtime dependency
+          remove-references-to \
+            -t "$NIX_CC" \
+            -t "$NIX_BINTOOLS" \
+            -- "$rbConfig" "$out"/lib/libruby*
+          sed -i '/CC_VERSION_MESSAGE/d' $rbConfig
+        '' + ''
 
           # Allow to override compiler. This is important for cross compiling as
           # we need to set a compiler that is different from the build one.
@@ -255,8 +251,13 @@ let
           fi
 
           fallback_cc=$(unset CC; $out/bin/ruby -rrbconfig -e 'puts RbConfig::CONFIG["CC"]')
-          if [[ "$fallback_cc" != "$CC" ]]; then
-             echo "CC='$fallback_cc' should be '$CC' by default" >&2
+        '' + (if jitSupport then ''
+          expected_fallback_cc=$CC
+        '' else ''
+          expected_fallback_cc=$NIX_STORE/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-''${NIX_CC#"$NIX_STORE"/*-}/bin/$NIX_CC_BASENAME
+        '') + ''
+          if [[ "$fallback_cc" != "$expected_fallback_cc" ]]; then
+             echo "CC='$fallback_cc' should be '$expected_fallback_cc' by default" >&2
              false
           fi
         '';

From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] devShellTools.unstructuredDerivationInputEnv: Skip args
Date: Fri, 05 Jul 2024 11:16:50 +0000
Message-ID: <324789.patch.bde2e05c7043@nixpkgs.nixlore.dev>
In-Reply-To: <324789@nixpkgs.nixlore.dev>
References: <324789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324789/commits/bde2e05c7043a71ba1272b5849e94906c95592ee
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/dev-shell-tools/default.nix      |  4 +++-
 .../build-support/dev-shell-tools/tests/default.nix | 13 +++++++++++--
 2 files changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/dev-shell-tools/default.nix b/pkgs/build-support/dev-shell-tools/default.nix
index 44724c4f311e..7d21b5990976 100644
--- a/pkgs/build-support/dev-shell-tools/default.nix
+++ b/pkgs/build-support/dev-shell-tools/default.nix
@@ -28,7 +28,9 @@ rec {
         then lib.nameValuePair "${name}Path" "${writeText "pass-as-text-${name}" str}"
         else lib.nameValuePair name str
       )
-      drvAttrs;
+      (removeAttrs drvAttrs [
+        "args"
+      ]);
 
   derivationOutputEnv = { outputList, outputMap }:
     # A mapping from output name to the nix store path where they should end up
diff --git a/pkgs/build-support/dev-shell-tools/tests/default.nix b/pkgs/build-support/dev-shell-tools/tests/default.nix
index 49df8f410b59..a591b9ecc6ba 100644
--- a/pkgs/build-support/dev-shell-tools/tests/default.nix
+++ b/pkgs/build-support/dev-shell-tools/tests/default.nix
@@ -66,6 +66,7 @@ in
         aPackageAttrSet = hello;
         anOutPath = hello.outPath;
         anAnAlternateOutput = zlib.dev;
+        args = [ "args must not be added to the environment" "Nix doesn't do it." ];
 
         passAsFile = [ "bar" ];
         bar = ''
@@ -107,6 +108,10 @@ in
       installPhase = "touch $out";
 
       checkPhase = ''
+        fail() {
+          echo "$@" >&2
+          exit 1
+        }
         checkAttr() {
           echo checking attribute $1...
           if [[ "$2" != "$3" ]]; then
@@ -124,6 +129,8 @@ in
               (removeAttrs
                 result
                 [
+                  "args"
+
                   # Nix puts it in workdir, which is not a concept for
                   # unstructuredDerivationInputEnv, so we have to put it in the
                   # store instead. This means the full path won't match.
@@ -141,7 +148,9 @@ in
           # [[ "$(basename $exampleBarPathString)" = "$(basename $barPath)" ]]
         )
 
-        touch $out
+        ''${args:+fail "args should not be set by Nix. We don't expect it to and unstructuredDerivationInputEnv removes it."}
       '';
-    } // drvAttrs);
+    } // removeAttrs drvAttrs [
+      "args"
+    ]);
 }

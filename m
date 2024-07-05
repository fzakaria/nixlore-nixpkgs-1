From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] devShellTools.unstructuredDerivationInputEnv: Support older Nix
Date: Fri, 05 Jul 2024 11:16:55 +0000
Message-ID: <324789.patch.b3561f17f6df@nixpkgs.nixlore.dev>
In-Reply-To: <324789@nixpkgs.nixlore.dev>
References: <324789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324789/commits/b3561f17f6df73b079cc81600ee88853fa2ffa13
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/dev-shell-tools/default.nix       | 12 ++++++++----
 pkgs/build-support/dev-shell-tools/tests/default.nix |  4 +++-
 2 files changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/build-support/dev-shell-tools/default.nix b/pkgs/build-support/dev-shell-tools/default.nix
index 0a3acdcfb076..487be834727f 100644
--- a/pkgs/build-support/dev-shell-tools/default.nix
+++ b/pkgs/build-support/dev-shell-tools/default.nix
@@ -31,10 +31,14 @@ rec {
         in if lib.elem name (drvAttrs.passAsFile or [])
         then
           let
-            nameHash = builtins.convertHash {
-              hash = "sha256:" + builtins.hashString "sha256" name;
-              toHashFormat = "nix32";
-            };
+            nameHash =
+              if builtins?convertHash
+              then builtins.convertHash {
+                hash = "sha256:" + builtins.hashString "sha256" name;
+                toHashFormat = "nix32";
+              }
+              else
+                builtins.hashString "sha256" name;
             basename = ".attr-${nameHash}";
           in
             lib.nameValuePair "${name}Path" "${
diff --git a/pkgs/build-support/dev-shell-tools/tests/default.nix b/pkgs/build-support/dev-shell-tools/tests/default.nix
index 7efe33c99d49..d78372b11ae0 100644
--- a/pkgs/build-support/dev-shell-tools/tests/default.nix
+++ b/pkgs/build-support/dev-shell-tools/tests/default.nix
@@ -149,7 +149,9 @@ lib.recurseIntoAttrs {
 
           diff $exampleBarPathString $barPath
 
-          [[ "$(basename $exampleBarPathString)" = "$(basename $barPath)" ]]
+          ${lib.optionalString (builtins?convertHash) ''
+            [[ "$(basename $exampleBarPathString)" = "$(basename $barPath)" ]]
+          ''}
         )
 
         ''${args:+fail "args should not be set by Nix. We don't expect it to and unstructuredDerivationInputEnv removes it."}

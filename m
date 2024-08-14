From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchPypiLegacy: Pass cacert to enable TLS verification when username/password is used
Date: Wed, 14 Aug 2024 02:22:10 +0000
Message-ID: <334516.patch.aa97b8e29347@nixpkgs.nixlore.dev>
In-Reply-To: <334516@nixpkgs.nixlore.dev>
References: <334516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334516/commits/aa97b8e29347c084b91befe722ebadb60f231c38
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The intent was for TLS verification to be enabled when transfering credentials only, and normally disabled for long-term reproducibility.

See https://github.com/nix-community/poetry2nix/issues/1740

(cherry picked from commit bed19bdf39b3a13ecaba4286ba69634584f0b556)
---
 .../build-support/fetchpypilegacy/default.nix | 90 ++++++++++---------
 1 file changed, 49 insertions(+), 41 deletions(-)

diff --git a/pkgs/build-support/fetchpypilegacy/default.nix b/pkgs/build-support/fetchpypilegacy/default.nix
index b2715f85dd86..fd73bc22dc8d 100644
--- a/pkgs/build-support/fetchpypilegacy/default.nix
+++ b/pkgs/build-support/fetchpypilegacy/default.nix
@@ -3,7 +3,8 @@
   runCommand,
   lib,
   python3,
-}:
+  cacert,
+}@pkgs:
 let
   inherit (lib)
     optionalAttrs
@@ -18,45 +19,52 @@ let
 
   impureEnvVars = fetchers.proxyImpureEnvVars ++ optional inPureEvalMode "NETRC";
 in
-{
-  # package name
-  pname,
-  # Package index
-  url ? null,
-  # Multiple package indices to consider
-  urls ? [ ],
-  # filename including extension
-  file,
-  # SRI hash
-  hash,
-  # allow overriding the derivation name
-  name ? null,
-}:
-let
-  urls' = urls ++ optional (url != null) url;
+lib.makeOverridable (
+  {
+    # package name
+    pname,
+    # Package index
+    url ? null,
+    # Multiple package indices to consider
+    urls ? [ ],
+    # filename including extension
+    file,
+    # SRI hash
+    hash,
+    # allow overriding the derivation name
+    name ? null,
+    # allow overriding cacert using src.override { cacert = cacert.override { extraCertificateFiles = [ ./path/to/cert.pem ]; }; }
+    cacert ? pkgs.cacert,
+  }:
+  let
+    urls' = urls ++ optional (url != null) url;
 
-  pathParts = filter ({ prefix, path }: "NETRC" == prefix) builtins.nixPath;
-  netrc_file = if (pathParts != [ ]) then (head pathParts).path else "";
+    pathParts = filter ({ prefix, path }: "NETRC" == prefix) builtins.nixPath;
+    netrc_file = if (pathParts != [ ]) then (head pathParts).path else "";
 
-in
-# Assert that we have at least one URL
-assert urls' != [ ];
-runCommand file
-  (
-    {
-      nativeBuildInputs = [ python3 ];
-      inherit impureEnvVars;
-      outputHashMode = "flat";
-      # if hash is empty select a default algo to let nix propose the actual hash.
-      outputHashAlgo = if hash == "" then "sha256" else null;
-      outputHash = hash;
-    }
-    // optionalAttrs (name != null) { inherit name; }
-    // optionalAttrs (!inPureEvalMode) { env.NETRC = netrc_file; }
-  )
-  ''
-    python ${./fetch-legacy.py} ${
-      concatStringsSep " " (map (url: "--url ${escapeShellArg url}") urls')
-    } --pname ${pname} --filename ${file}
-    mv ${file} $out
-  ''
+  in
+  # Assert that we have at least one URL
+  assert urls' != [ ];
+  runCommand file
+    (
+      {
+        nativeBuildInputs = [
+          python3
+          cacert
+        ];
+        inherit impureEnvVars;
+        outputHashMode = "flat";
+        # if hash is empty select a default algo to let nix propose the actual hash.
+        outputHashAlgo = if hash == "" then "sha256" else null;
+        outputHash = hash;
+      }
+      // optionalAttrs (name != null) { inherit name; }
+      // optionalAttrs (!inPureEvalMode) { env.NETRC = netrc_file; }
+    )
+    ''
+      python ${./fetch-legacy.py} ${
+        concatStringsSep " " (map (url: "--url ${escapeShellArg url}") urls')
+      } --pname ${pname} --filename ${file}
+      mv ${file} $out
+    ''
+)

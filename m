From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fetchurl: set SSL_CERT_FILE based on finalAttrs
Date: Sun, 29 Jun 2025 12:55:35 +0000
Message-ID: <420978.patch.92915a2c03e1@nixpkgs.nixlore.dev>
In-Reply-To: <420978@nixpkgs.nixlore.dev>
References: <420978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420978/commits/92915a2c03e1bca727cbbbd696c296a37eb13d73
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can cause an insecure derivation when overriding deriviations with
empty output hashes (as done by nix-update)

See https://github.com/Mic92/nix-update/issues/397

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/build-support/fetchurl/default.nix | 139 ++++++++++++------------
 pkgs/build-support/fetchurl/tests.nix   |  32 ++++++
 2 files changed, 103 insertions(+), 68 deletions(-)

diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
index f948b9ee88aa..eb193d400b50 100644
--- a/pkgs/build-support/fetchurl/default.nix
+++ b/pkgs/build-support/fetchurl/default.nix
@@ -206,80 +206,83 @@ assert
       curlOptsList = [ ${lib.concatMapStringsSep " " lib.strings.escapeNixString curlOpts} ];'' true;
 
 stdenvNoCC.mkDerivation (
+  finalAttrs:
   (
-    if (pname != "" && version != "") then
-      { inherit pname version; }
-    else
-      {
-        name =
-          if showURLs then
-            "urls"
-          else if name != "" then
-            name
-          else
-            baseNameOf (toString (builtins.head urls_));
-      }
-  )
-  // {
-    builder = ./builder.sh;
-
-    nativeBuildInputs = [ curl ] ++ nativeBuildInputs;
-
-    urls = urls_;
-
-    # If set, prefer the content-addressable mirrors
-    # (http://tarballs.nixos.org) over the original URLs.
-    preferHashedMirrors = false;
-
-    # New-style output content requirements.
-    inherit (hash_) outputHashAlgo outputHash;
-
-    # Disable TLS verification only when we know the hash and no credentials are
-    # needed to access the resource
-    SSL_CERT_FILE =
-      if
-        (
-          hash_.outputHash == ""
-          || hash_.outputHash == lib.fakeSha256
-          || hash_.outputHash == lib.fakeSha512
-          || hash_.outputHash == lib.fakeHash
-          || netrcPhase != null
-        )
-      then
-        "${cacert}/etc/ssl/certs/ca-bundle.crt"
+    (
+      if (pname != "" && version != "") then
+        { inherit pname version; }
       else
-        "/no-cert-file.crt";
+        {
+          name =
+            if showURLs then
+              "urls"
+            else if name != "" then
+              name
+            else
+              baseNameOf (toString (builtins.head urls_));
+        }
+    )
+    // {
+      builder = ./builder.sh;
+
+      nativeBuildInputs = [ curl ] ++ nativeBuildInputs;
+
+      urls = urls_;
+
+      # If set, prefer the content-addressable mirrors
+      # (http://tarballs.nixos.org) over the original URLs.
+      preferHashedMirrors = false;
+
+      # New-style output content requirements.
+      inherit (hash_) outputHashAlgo outputHash;
+
+      # Disable TLS verification only when we know the hash and no credentials are
+      # needed to access the resource
+      SSL_CERT_FILE =
+        if
+          (
+            finalAttrs.outputHash == ""
+            || finalAttrs.outputHash == lib.fakeSha256
+            || finalAttrs.outputHash == lib.fakeSha512
+            || finalAttrs.outputHash == lib.fakeHash
+            || netrcPhase != null
+          )
+        then
+          "${cacert}/etc/ssl/certs/ca-bundle.crt"
+        else
+          "/no-cert-file.crt";
 
-    outputHashMode = if (recursiveHash || executable) then "recursive" else "flat";
+      outputHashMode = if (recursiveHash || executable) then "recursive" else "flat";
 
-    inherit curlOpts;
-    curlOptsList = lib.escapeShellArgs curlOptsList;
-    inherit
-      showURLs
-      mirrorsFile
-      postFetch
-      downloadToTemp
-      executable
-      ;
+      inherit curlOpts;
+      curlOptsList = lib.escapeShellArgs curlOptsList;
+      inherit
+        showURLs
+        mirrorsFile
+        postFetch
+        downloadToTemp
+        executable
+        ;
 
-    impureEnvVars = impureEnvVars ++ netrcImpureEnvVars;
+      impureEnvVars = impureEnvVars ++ netrcImpureEnvVars;
 
-    nixpkgsVersion = lib.trivial.release;
+      nixpkgsVersion = lib.trivial.release;
 
-    inherit preferLocalBuild;
+      inherit preferLocalBuild;
 
-    postHook =
-      if netrcPhase == null then
-        null
-      else
-        ''
-          ${netrcPhase}
-          curlOpts="$curlOpts --netrc-file $PWD/netrc"
-        '';
-
-    inherit meta;
-    passthru = {
-      inherit url;
-    } // passthru;
-  }
+      postHook =
+        if netrcPhase == null then
+          null
+        else
+          ''
+            ${netrcPhase}
+            curlOpts="$curlOpts --netrc-file $PWD/netrc"
+          '';
+
+      inherit meta;
+      passthru = {
+        inherit url;
+      } // passthru;
+    }
+  )
 )
diff --git a/pkgs/build-support/fetchurl/tests.nix b/pkgs/build-support/fetchurl/tests.nix
index 8d9064141f23..519978c3b5b4 100644
--- a/pkgs/build-support/fetchurl/tests.nix
+++ b/pkgs/build-support/fetchurl/tests.nix
@@ -3,6 +3,8 @@
   fetchurl,
   jq,
   moreutils,
+  writeText,
+  runCommand,
   ...
 }:
 {
@@ -22,4 +24,34 @@
         ${jq}/bin/jq -r '.headers.Hello' $out | ${moreutils}/bin/sponge $out
       '';
     };
+
+  sslCertFileOverride =
+    let
+      contents = ''
+        example!
+      '';
+      file = writeText "example.txt" contents;
+
+      src = testers.invalidateFetcherByDrvHash fetchurl {
+        url = "file://${file}";
+        sha256 = builtins.hashString "sha256" contents;
+      };
+
+      srcWithOverride = src.overrideAttrs {
+        outputHash = "";
+      };
+    in
+    runCommand "test-fetchurl-override" { } ''
+      touch $out
+      # Make sure TLS verification is disabled in src, as it has a valid hash
+      if [ "${src.SSL_CERT_FILE}" != "/no-cert-file.crt" ]; then
+        echo "Unexpected value for src.SSL_CERT_FILE: ${src.SSL_CERT_FILE}" >&2
+        exit 2
+      fi
+      # Make sure TLS verification is enabled in srcWithOverride, as it has an empty hash
+      if [ "${src.SSL_CERT_FILE}" == "${srcWithOverride.SSL_CERT_FILE}" ]; then
+        echo "Unexpected value for srcWithOverride.SSL_CERT_FILE: ${srcWithOverride.SSL_CERT_FILE}" >&2
+        exit 1
+      fi
+    '';
 }

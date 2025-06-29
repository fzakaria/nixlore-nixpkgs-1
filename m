From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fetchurl: harden SSL_CERT_FILE logic in builder
Date: Sun, 29 Jun 2025 12:55:36 +0000
Message-ID: <420978.patch.046698b5679b@nixpkgs.nixlore.dev>
In-Reply-To: <420978@nixpkgs.nixlore.dev>
References: <420978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420978/commits/046698b5679b1976b921c5c5da0ecf4c369d1879
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should serve as a last line of defense, in case of a regression in
the fetchurl derivation.

See https://github.com/NixOS/nixpkgs/pull/420978#issuecomment-3020393211

Co-authored-by: Jeff Huffman <tejing@tejing.com>
Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/build-support/fetchurl/builder.sh  |  6 ++++++
 pkgs/build-support/fetchurl/default.nix | 17 ++++++++---------
 2 files changed, 14 insertions(+), 9 deletions(-)

diff --git a/pkgs/build-support/fetchurl/builder.sh b/pkgs/build-support/fetchurl/builder.sh
index b7b1bfa5eb99..9d88563e7e15 100644
--- a/pkgs/build-support/fetchurl/builder.sh
+++ b/pkgs/build-support/fetchurl/builder.sh
@@ -19,6 +19,12 @@ curl=(
 )
 
 if ! [ -f "$SSL_CERT_FILE" ]; then
+    for prefetchHash in $prefetchHashes; do
+        if [ "$outputHash" == "$prefetchHash" ]; then
+            echo "error: Refusing non-SSL-protected prefetch."
+            exit 1
+        fi
+    done
     curl+=(--insecure)
 fi
 
diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
index eb193d400b50..1cf968de28de 100644
--- a/pkgs/build-support/fetchurl/default.nix
+++ b/pkgs/build-support/fetchurl/default.nix
@@ -236,18 +236,17 @@ stdenvNoCC.mkDerivation (
       # New-style output content requirements.
       inherit (hash_) outputHashAlgo outputHash;
 
+      prefetchHashes = [
+        ""
+        lib.fakeHash
+        lib.fakeSha256
+        lib.fakeSha512
+      ];
+
       # Disable TLS verification only when we know the hash and no credentials are
       # needed to access the resource
       SSL_CERT_FILE =
-        if
-          (
-            finalAttrs.outputHash == ""
-            || finalAttrs.outputHash == lib.fakeSha256
-            || finalAttrs.outputHash == lib.fakeSha512
-            || finalAttrs.outputHash == lib.fakeHash
-            || netrcPhase != null
-          )
-        then
+        if (builtins.elem finalAttrs.outputHash finalAttrs.prefetchHashes || netrcPhase != null) then
           "${cacert}/etc/ssl/certs/ca-bundle.crt"
         else
           "/no-cert-file.crt";

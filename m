From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] azure-sdk-for-cpp: Drop wrapping derivation
Date: Sun, 13 Oct 2024 07:05:35 +0000
Message-ID: <348202.patch.6588a1550b35@nixpkgs.nixlore.dev>
In-Reply-To: <348202@nixpkgs.nixlore.dev>
References: <348202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348202/commits/6588a1550b351a654227f9e007e29d5bf0af2f12
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's cleaner to make the SDK a dedicated scope and force call sites
to list the modules they actually need.
This makes the top-level package significantly simpler.
---
 .../az/azure-sdk-for-cpp/c-shared-utility.nix |   7 +-
 pkgs/by-name/az/azure-sdk-for-cpp/core.nix    |   4 +-
 .../by-name/az/azure-sdk-for-cpp/identity.nix |   4 +-
 pkgs/by-name/az/azure-sdk-for-cpp/package.nix | 130 +++++++-----------
 pkgs/by-name/az/azure-sdk-for-cpp/umock-c.nix |   4 +-
 5 files changed, 58 insertions(+), 91 deletions(-)

diff --git a/pkgs/by-name/az/azure-sdk-for-cpp/c-shared-utility.nix b/pkgs/by-name/az/azure-sdk-for-cpp/c-shared-utility.nix
index a98df731abb7..62f2b95eec9e 100644
--- a/pkgs/by-name/az/azure-sdk-for-cpp/c-shared-utility.nix
+++ b/pkgs/by-name/az/azure-sdk-for-cpp/c-shared-utility.nix
@@ -3,7 +3,8 @@
   stdenv,
   fetchFromGitHub,
   apple-sdk,
-  azure-sdk-for-cpp,
+  macro-utils-c,
+  umock-c,
   cmake,
   ninja,
   pkg-config,
@@ -38,8 +39,8 @@ stdenv.mkDerivation {
     pkg-config
   ];
   buildInputs = [
-    azure-sdk-for-cpp.pkgs.macro-utils-c
-    azure-sdk-for-cpp.pkgs.umock-c
+    macro-utils-c
+    umock-c
   ]
   ++ lib.optional stdenv.hostPlatform.isDarwin apple-sdk;
   propagatedBuildInputs = [ curl ] ++ lib.optional (!stdenv.hostPlatform.isDarwin) openssl;
diff --git a/pkgs/by-name/az/azure-sdk-for-cpp/core.nix b/pkgs/by-name/az/azure-sdk-for-cpp/core.nix
index 358dca5dde0a..3a58e80ef9c2 100644
--- a/pkgs/by-name/az/azure-sdk-for-cpp/core.nix
+++ b/pkgs/by-name/az/azure-sdk-for-cpp/core.nix
@@ -1,12 +1,12 @@
 {
   stdenv,
-  azure-sdk-for-cpp,
   fetchFromGitHub,
   cmake,
   ninja,
   curl,
   libxml2,
   nix-update-script,
+  meta,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "azure-sdk-for-cpp-core";
@@ -64,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
   doCheck = false;
 
   meta = (
-    azure-sdk-for-cpp.meta
+    meta
     // {
       description = "Azure SDK Core Library for C++";
       changelog = "https://github.com/Azure/azure-sdk-for-cpp/blob/main/sdk/core/azure-core/CHANGELOG.md";
diff --git a/pkgs/by-name/az/azure-sdk-for-cpp/identity.nix b/pkgs/by-name/az/azure-sdk-for-cpp/identity.nix
index e6108073499b..dac966e8be77 100644
--- a/pkgs/by-name/az/azure-sdk-for-cpp/identity.nix
+++ b/pkgs/by-name/az/azure-sdk-for-cpp/identity.nix
@@ -1,12 +1,12 @@
 {
   stdenv,
   fetchFromGitHub,
-  core,
-  meta,
   cmake,
   ninja,
   openssl,
+  core,
   nix-update-script,
+  meta,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "azure-sdk-for-cpp-identity";
diff --git a/pkgs/by-name/az/azure-sdk-for-cpp/package.nix b/pkgs/by-name/az/azure-sdk-for-cpp/package.nix
index 0f70a79297c0..aa56960e3b13 100644
--- a/pkgs/by-name/az/azure-sdk-for-cpp/package.nix
+++ b/pkgs/by-name/az/azure-sdk-for-cpp/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenvNoCC,
   newScope,
   stdenv,
   cmake,
@@ -10,87 +9,54 @@
   apple-sdk,
   openssl,
 }:
-stdenvNoCC.mkDerivation (finalAttrs: {
-  name = "azure-sdk-for-cpp";
+lib.makeScope newScope (
+  self:
+  let
+    callPackage = self.callPackage;
+  in
+  {
+    # So you can override inputs for the entire scope easily.
+    inherit
+      stdenv
+      cmake
+      ninja
+      pkg-config
+      curl
+      openssl
+      apple-sdk
+      ;
 
-  propagatedBuildInputs = [
-    finalAttrs.passthru.pkgs.core
-    finalAttrs.passthru.pkgs.core-amqp
-    finalAttrs.passthru.pkgs.core-tracing-opentelemetry
-    finalAttrs.passthru.pkgs.data-tables
-    finalAttrs.passthru.pkgs.identity
-    finalAttrs.passthru.pkgs.messaging-eventhubs
-    finalAttrs.passthru.pkgs.messaging-eventhubs-checkpointstore-blob
-    finalAttrs.passthru.pkgs.security-attestation
-    finalAttrs.passthru.pkgs.security-keyvault-administration
-    finalAttrs.passthru.pkgs.security-keyvault-certificates
-    finalAttrs.passthru.pkgs.security-keyvault-keys
-    finalAttrs.passthru.pkgs.security-keyvault-secrets
-    finalAttrs.passthru.pkgs.storage-blobs
-    finalAttrs.passthru.pkgs.storage-common
-    finalAttrs.passthru.pkgs.storage-files-datalake
-    finalAttrs.passthru.pkgs.storage-files-shares
-    finalAttrs.passthru.pkgs.storage-queues
-  ];
+    c-shared-utility = callPackage ./c-shared-utility.nix { };
+    macro-utils-c = callPackage ./macro-utils-c.nix { };
+    umock-c = callPackage ./umock-c.nix { };
 
-  buildCommand = ''
-    mkdir $out
-  '';
+    core = callPackage ./core.nix { };
+    core-amqp = callPackage ./core-amqp.nix { };
+    core-tracing-opentelemetry = callPackage ./core-tracing-opentelemetry.nix { };
+    data-tables = callPackage ./data-tables.nix { };
+    identity = callPackage ./identity.nix { };
+    messaging-eventhubs = callPackage ./messaging-eventhubs.nix { };
+    messaging-eventhubs-checkpointstore-blob =
+      callPackage ./messaging-eventhubs-checkpointstore-blob.nix
+        { };
+    security-attestation = callPackage ./security-attestation.nix { };
+    security-keyvault-administration = callPackage ./security-keyvault-administration.nix { };
+    security-keyvault-certificates = callPackage ./security-keyvault-certificates.nix { };
+    security-keyvault-keys = callPackage ./security-keyvault-keys.nix { };
+    security-keyvault-secrets = callPackage ./security-keyvault-secrets.nix { };
+    storage-blobs = callPackage ./storage-blobs.nix { };
+    storage-common = callPackage ./storage-common.nix { };
+    storage-files-datalake = callPackage ./storage-files-datalake.nix { };
+    storage-files-shares = callPackage ./storage-files-shares.nix { };
+    storage-queues = callPackage ./storage-queues.nix { };
 
-  passthru = {
-    pkgs = lib.makeScope newScope (
-      self:
-      let
-        callPackage = self.callPackage;
-      in
-      {
-        # Ugly, but makeScope does not provide a `callPackageWith` variant.
-        inherit (finalAttrs) meta;
-
-        # So you can override inputs for the entire scope easily.
-        inherit
-          stdenv
-          cmake
-          ninja
-          pkg-config
-          curl
-          apple-sdk
-          openssl
-          ;
-
-        c-shared-utility = callPackage ./c-shared-utility.nix { };
-        macro-utils-c = callPackage ./macro-utils-c.nix { };
-        umock-c = callPackage ./umock-c.nix { };
-
-        core = callPackage ./core.nix { };
-        core-amqp = callPackage ./core-amqp.nix { };
-        core-tracing-opentelemetry = callPackage ./core-tracing-opentelemetry.nix { };
-        data-tables = callPackage ./data-tables.nix { };
-        identity = callPackage ./identity.nix { };
-        messaging-eventhubs = callPackage ./messaging-eventhubs.nix { };
-        messaging-eventhubs-checkpointstore-blob =
-          callPackage ./messaging-eventhubs-checkpointstore-blob.nix
-            { };
-        security-attestation = callPackage ./security-attestation.nix { };
-        security-keyvault-administration = callPackage ./security-keyvault-administration.nix { };
-        security-keyvault-certificates = callPackage ./security-keyvault-certificates.nix { };
-        security-keyvault-keys = callPackage ./security-keyvault-keys.nix { };
-        security-keyvault-secrets = callPackage ./security-keyvault-secrets.nix { };
-        storage-blobs = callPackage ./storage-blobs.nix { };
-        storage-common = callPackage ./storage-common.nix { };
-        storage-files-datalake = callPackage ./storage-files-datalake.nix { };
-        storage-files-shares = callPackage ./storage-files-shares.nix { };
-        storage-queues = callPackage ./storage-queues.nix { };
-      }
-    );
-  };
-
-  meta = {
-    homepage = "https://azure.github.io/azure-sdk-for-cpp";
-    description = "Azure SDK for C++";
-    sourceProvenance = [ lib.sourceTypes.fromSource ];
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.tobim ];
-    platforms = lib.platforms.all;
-  };
-})
+    meta = {
+      homepage = "https://azure.github.io/azure-sdk-for-cpp";
+      description = "Azure SDK for C++";
+      sourceProvenance = [ lib.sourceTypes.fromSource ];
+      license = lib.licenses.mit;
+      maintainers = [ lib.maintainers.tobim ];
+      platforms = lib.platforms.all;
+    };
+  }
+)
diff --git a/pkgs/by-name/az/azure-sdk-for-cpp/umock-c.nix b/pkgs/by-name/az/azure-sdk-for-cpp/umock-c.nix
index 1008e493a020..a56250ef4d30 100644
--- a/pkgs/by-name/az/azure-sdk-for-cpp/umock-c.nix
+++ b/pkgs/by-name/az/azure-sdk-for-cpp/umock-c.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   cmake,
   ninja,
-  azure-sdk-for-cpp,
+  macro-utils-c,
 }:
 stdenv.mkDerivation {
   pname = "azure-umock-c";
@@ -25,7 +25,7 @@ stdenv.mkDerivation {
     cmake
     ninja
   ];
-  buildInputs = [ azure-sdk-for-cpp.pkgs.macro-utils-c ];
+  buildInputs = [ macro-utils-c ];
 
   cmakeFlags = [
     "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"

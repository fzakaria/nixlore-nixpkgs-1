From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] azure-sdk-for-cpp: add a note about disabled checks
Date: Sun, 13 Oct 2024 07:05:39 +0000
Message-ID: <348202.patch.651d15c226bd@nixpkgs.nixlore.dev>
In-Reply-To: <348202@nixpkgs.nixlore.dev>
References: <348202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348202/commits/651d15c226bd22506796feb11042a7b2ff86991f
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/azure-sdk-for-cpp/core-amqp.nix     | 1 +
 .../libraries/azure-sdk-for-cpp/core-tracing-opentelemetry.nix | 1 +
 pkgs/development/libraries/azure-sdk-for-cpp/core.nix          | 3 +++
 pkgs/development/libraries/azure-sdk-for-cpp/data-tables.nix   | 1 +
 pkgs/development/libraries/azure-sdk-for-cpp/identity.nix      | 1 +
 .../messaging-eventhubs-checkpointstore-blob.nix               | 1 +
 .../libraries/azure-sdk-for-cpp/messaging-eventhubs.nix        | 1 +
 .../libraries/azure-sdk-for-cpp/security-attestation.nix       | 1 +
 .../azure-sdk-for-cpp/security-keyvault-administration.nix     | 1 +
 .../azure-sdk-for-cpp/security-keyvault-certificates.nix       | 1 +
 .../libraries/azure-sdk-for-cpp/security-keyvault-keys.nix     | 1 +
 .../libraries/azure-sdk-for-cpp/security-keyvault-secrets.nix  | 1 +
 pkgs/development/libraries/azure-sdk-for-cpp/storage-blobs.nix | 1 +
 .../development/libraries/azure-sdk-for-cpp/storage-common.nix | 1 +
 .../libraries/azure-sdk-for-cpp/storage-files-datalake.nix     | 1 +
 .../libraries/azure-sdk-for-cpp/storage-files-shares.nix       | 1 +
 .../development/libraries/azure-sdk-for-cpp/storage-queues.nix | 1 +
 17 files changed, 19 insertions(+)

diff --git a/pkgs/development/libraries/azure-sdk-for-cpp/core-amqp.nix b/pkgs/development/libraries/azure-sdk-for-cpp/core-amqp.nix
index 37692811b8da..c6cfa768a58d 100644
--- a/pkgs/development/libraries/azure-sdk-for-cpp/core-amqp.nix
+++ b/pkgs/development/libraries/azure-sdk-for-cpp/core-amqp.nix
@@ -60,6 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
     moveToOutput "share/$(basename "$sourceRoot")-cpp/copyright" "$out"
   '';
 
+  # See note in ./core.nix.
   doCheck = false;
 
   passthru.updateScript = nix-update-script {
diff --git a/pkgs/development/libraries/azure-sdk-for-cpp/core-tracing-opentelemetry.nix b/pkgs/development/libraries/azure-sdk-for-cpp/core-tracing-opentelemetry.nix
index b17f7db6cda0..6977e8f144cd 100644
--- a/pkgs/development/libraries/azure-sdk-for-cpp/core-tracing-opentelemetry.nix
+++ b/pkgs/development/libraries/azure-sdk-for-cpp/core-tracing-opentelemetry.nix
@@ -52,6 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     moveToOutput "share/$(basename "$sourceRoot")-cpp/copyright" "$out"
   '';
 
+  # See note in ./core.nix.
   doCheck = false;
 
   passthru.updateScript = nix-update-script {
diff --git a/pkgs/development/libraries/azure-sdk-for-cpp/core.nix b/pkgs/development/libraries/azure-sdk-for-cpp/core.nix
index 3520617d5374..3d3faf8f2310 100644
--- a/pkgs/development/libraries/azure-sdk-for-cpp/core.nix
+++ b/pkgs/development/libraries/azure-sdk-for-cpp/core.nix
@@ -62,6 +62,9 @@ stdenv.mkDerivation (finalAttrs: {
     ];
   };
 
+  # Testing this is moderately involved, see:
+  # https://github.com/Azure/azure-sdk-for-cpp/blob/main/CONTRIBUTING.md#testing-the-project
+  # Unless issues arise, it does not seem worth the effort.
   doCheck = false;
 
   meta = (
diff --git a/pkgs/development/libraries/azure-sdk-for-cpp/data-tables.nix b/pkgs/development/libraries/azure-sdk-for-cpp/data-tables.nix
index 61f92bce0c64..4a5e468b04c2 100644
--- a/pkgs/development/libraries/azure-sdk-for-cpp/data-tables.nix
+++ b/pkgs/development/libraries/azure-sdk-for-cpp/data-tables.nix
@@ -56,6 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
     moveToOutput "share/$(basename "$sourceRoot")-cpp/copyright" "$out"
   '';
 
+  # See note in ./core.nix.
   doCheck = false;
 
   passthru.updateScript = nix-update-script {
diff --git a/pkgs/development/libraries/azure-sdk-for-cpp/identity.nix b/pkgs/development/libraries/azure-sdk-for-cpp/identity.nix
index d8e174d6b0ac..5e32b14dbe7c 100644
--- a/pkgs/development/libraries/azure-sdk-for-cpp/identity.nix
+++ b/pkgs/development/libraries/azure-sdk-for-cpp/identity.nix
@@ -52,6 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     moveToOutput "share/$(basename "$sourceRoot")-cpp/copyright" "$out"
   '';
 
+  # See note in ./core.nix.
   doCheck = false;
 
   passthru.updateScript = nix-update-script {
diff --git a/pkgs/development/libraries/azure-sdk-for-cpp/messaging-eventhubs-checkpointstore-blob.nix b/pkgs/development/libraries/azure-sdk-for-cpp/messaging-eventhubs-checkpointstore-blob.nix
index e32d9124973e..c13839413b9b 100644
--- a/pkgs/development/libraries/azure-sdk-for-cpp/messaging-eventhubs-checkpointstore-blob.nix
+++ b/pkgs/development/libraries/azure-sdk-for-cpp/messaging-eventhubs-checkpointstore-blob.nix
@@ -56,6 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
     moveToOutput "share/$(basename "$sourceRoot")-cpp/copyright" "$out"
   '';
 
+  # See note in ./core.nix.
   doCheck = false;
 
   passthru.updateScript = nix-update-script {
diff --git a/pkgs/development/libraries/azure-sdk-for-cpp/messaging-eventhubs.nix b/pkgs/development/libraries/azure-sdk-for-cpp/messaging-eventhubs.nix
index f6de6c9091bf..53f90ed64848 100644
--- a/pkgs/development/libraries/azure-sdk-for-cpp/messaging-eventhubs.nix
+++ b/pkgs/development/libraries/azure-sdk-for-cpp/messaging-eventhubs.nix
@@ -55,6 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
     moveToOutput "share/$(basename "$sourceRoot")-cpp/copyright" "$out"
   '';
 
+  # See note in ./core.nix.
   doCheck = false;
 
   passthru.updateScript = nix-update-script {
diff --git a/pkgs/development/libraries/azure-sdk-for-cpp/security-attestation.nix b/pkgs/development/libraries/azure-sdk-for-cpp/security-attestation.nix
index 82b6b7a3052a..bc30ed100f4d 100644
--- a/pkgs/development/libraries/azure-sdk-for-cpp/security-attestation.nix
+++ b/pkgs/development/libraries/azure-sdk-for-cpp/security-attestation.nix
@@ -61,6 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
     ];
   };
 
+  # See note in ./core.nix.
   doCheck = false;
 
   meta = (
diff --git a/pkgs/development/libraries/azure-sdk-for-cpp/security-keyvault-administration.nix b/pkgs/development/libraries/azure-sdk-for-cpp/security-keyvault-administration.nix
index 6d05cf2e3bc7..a5aabce2b0e3 100644
--- a/pkgs/development/libraries/azure-sdk-for-cpp/security-keyvault-administration.nix
+++ b/pkgs/development/libraries/azure-sdk-for-cpp/security-keyvault-administration.nix
@@ -50,6 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     moveToOutput "share/$(basename "$sourceRoot")-cpp/copyright" "$out"
   '';
 
+  # See note in ./core.nix.
   doCheck = false;
 
   passthru.updateScript = nix-update-script {
diff --git a/pkgs/development/libraries/azure-sdk-for-cpp/security-keyvault-certificates.nix b/pkgs/development/libraries/azure-sdk-for-cpp/security-keyvault-certificates.nix
index 35cf2d75b480..d3282397f0d5 100644
--- a/pkgs/development/libraries/azure-sdk-for-cpp/security-keyvault-certificates.nix
+++ b/pkgs/development/libraries/azure-sdk-for-cpp/security-keyvault-certificates.nix
@@ -50,6 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     moveToOutput "share/$(basename "$sourceRoot")-cpp/copyright" "$out"
   '';
 
+  # See note in ./core.nix.
   doCheck = false;
 
   passthru.updateScript = nix-update-script {
diff --git a/pkgs/development/libraries/azure-sdk-for-cpp/security-keyvault-keys.nix b/pkgs/development/libraries/azure-sdk-for-cpp/security-keyvault-keys.nix
index 68d304c843cd..c11a3b284d33 100644
--- a/pkgs/development/libraries/azure-sdk-for-cpp/security-keyvault-keys.nix
+++ b/pkgs/development/libraries/azure-sdk-for-cpp/security-keyvault-keys.nix
@@ -50,6 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     moveToOutput "share/$(basename "$sourceRoot")-cpp/copyright" "$out"
   '';
 
+  # See note in ./core.nix.
   doCheck = false;
 
   passthru.updateScript = nix-update-script {
diff --git a/pkgs/development/libraries/azure-sdk-for-cpp/security-keyvault-secrets.nix b/pkgs/development/libraries/azure-sdk-for-cpp/security-keyvault-secrets.nix
index f91b0cb8516c..9e8da96a0490 100644
--- a/pkgs/development/libraries/azure-sdk-for-cpp/security-keyvault-secrets.nix
+++ b/pkgs/development/libraries/azure-sdk-for-cpp/security-keyvault-secrets.nix
@@ -50,6 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     moveToOutput "share/$(basename "$sourceRoot")-cpp/copyright" "$out"
   '';
 
+  # See note in ./core.nix.
   doCheck = false;
 
   passthru.updateScript = nix-update-script {
diff --git a/pkgs/development/libraries/azure-sdk-for-cpp/storage-blobs.nix b/pkgs/development/libraries/azure-sdk-for-cpp/storage-blobs.nix
index 402c75ae8245..9e338ee0f427 100644
--- a/pkgs/development/libraries/azure-sdk-for-cpp/storage-blobs.nix
+++ b/pkgs/development/libraries/azure-sdk-for-cpp/storage-blobs.nix
@@ -50,6 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     moveToOutput "share/$(basename "$sourceRoot")-cpp/copyright" "$out"
   '';
 
+  # See note in ./core.nix.
   doCheck = false;
 
   passthru.updateScript = nix-update-script {
diff --git a/pkgs/development/libraries/azure-sdk-for-cpp/storage-common.nix b/pkgs/development/libraries/azure-sdk-for-cpp/storage-common.nix
index 3003056995dc..284e2ad12e65 100644
--- a/pkgs/development/libraries/azure-sdk-for-cpp/storage-common.nix
+++ b/pkgs/development/libraries/azure-sdk-for-cpp/storage-common.nix
@@ -56,6 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
     moveToOutput "share/$(basename "$sourceRoot")-cpp/copyright" "$out"
   '';
 
+  # See note in ./core.nix.
   doCheck = false;
 
   passthru.updateScript = nix-update-script {
diff --git a/pkgs/development/libraries/azure-sdk-for-cpp/storage-files-datalake.nix b/pkgs/development/libraries/azure-sdk-for-cpp/storage-files-datalake.nix
index 68e840661e1f..310154dd8b2b 100644
--- a/pkgs/development/libraries/azure-sdk-for-cpp/storage-files-datalake.nix
+++ b/pkgs/development/libraries/azure-sdk-for-cpp/storage-files-datalake.nix
@@ -54,6 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
     moveToOutput "share/$(basename "$sourceRoot")-cpp/copyright" "$out"
   '';
 
+  # See note in ./core.nix.
   doCheck = false;
 
   passthru.updateScript = nix-update-script {
diff --git a/pkgs/development/libraries/azure-sdk-for-cpp/storage-files-shares.nix b/pkgs/development/libraries/azure-sdk-for-cpp/storage-files-shares.nix
index 50dad78c3d25..141392b262e7 100644
--- a/pkgs/development/libraries/azure-sdk-for-cpp/storage-files-shares.nix
+++ b/pkgs/development/libraries/azure-sdk-for-cpp/storage-files-shares.nix
@@ -50,6 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     moveToOutput "share/$(basename "$sourceRoot")-cpp/copyright" "$out"
   '';
 
+  # See note in ./core.nix.
   doCheck = false;
 
   passthru.updateScript = nix-update-script {
diff --git a/pkgs/development/libraries/azure-sdk-for-cpp/storage-queues.nix b/pkgs/development/libraries/azure-sdk-for-cpp/storage-queues.nix
index cd3d1f114384..481aefb3459f 100644
--- a/pkgs/development/libraries/azure-sdk-for-cpp/storage-queues.nix
+++ b/pkgs/development/libraries/azure-sdk-for-cpp/storage-queues.nix
@@ -50,6 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     moveToOutput "share/$(basename "$sourceRoot")-cpp/copyright" "$out"
   '';
 
+  # See note in ./core.nix.
   doCheck = false;
 
   passthru.updateScript = nix-update-script {

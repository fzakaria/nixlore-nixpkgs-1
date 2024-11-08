From: "Philip White" <philip@0xfff.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] erigon: 3.0.4 -> 3.3.7
Date: Fri, 08 Nov 2024 22:41:53 +0000
Message-ID: <354622.patch.ba24f9b62624@nixpkgs.nixlore.dev>
In-Reply-To: <354622@nixpkgs.nixlore.dev>
References: <354622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354622/commits/ba24f9b62624a16247715023f71e570c80685207
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also add the version check hook.
---
 pkgs/by-name/er/erigon/package.nix | 44 ++++++++++++++----------------
 1 file changed, 20 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/er/erigon/package.nix b/pkgs/by-name/er/erigon/package.nix
index 262f5d1753cc..1fa71cb0d581 100644
--- a/pkgs/by-name/er/erigon/package.nix
+++ b/pkgs/by-name/er/erigon/package.nix
@@ -3,35 +3,27 @@
   buildGoModule,
   fetchFromGitHub,
   nix-update-script,
+  versionCheckHook,
 }:
 
 let
   pname = "erigon";
-  version = "3.0.4";
+  version = "3.3.7";
 in
 buildGoModule {
   inherit pname version;
 
   src = fetchFromGitHub {
-    owner = "ledgerwatch";
+    owner = "erigontech";
     repo = "erigon";
     tag = "v${version}";
-    hash = "sha256-MQpHRlKxWCBD2Tj9isxMKwvYBy9HtDkQPyKPse8uB3g=";
+    hash = "sha256-pvwZ71/68jrRqTIPQdmlhJ/BLFhsNjmtcVfiqIC274c=";
     fetchSubmodules = true;
   };
 
-  vendorHash = "sha256-ocnq97cMsiMgDTZhwZ/fiGzaHiSAiJckPwWZu2q3f58=";
+  vendorHash = "sha256-i/ri6HDaF8Mz7UgO14TPR1GBAxnmYuvWDP/B0L5gRd8=";
   proxyVendor = true;
 
-  # Build errors in mdbx when format hardening is enabled:
-  #   cc1: error: '-Wformat-security' ignored without '-Wformat' [-Werror=format-security]
-  hardeningDisable = [ "format" ];
-
-  # Fix error: 'Caught SIGILL in blst_cgo_init'
-  # https://github.com/bnb-chain/bsc/issues/1521
-  CGO_CFLAGS = "-O -D__BLST_PORTABLE__";
-  CGO_CFLAGS_ALLOW = "-O -D__BLST_PORTABLE__";
-
   subPackages = [
     "cmd/erigon"
     "cmd/evm"
@@ -40,14 +32,16 @@ buildGoModule {
   ];
 
   # Matches the tags to upstream's release build configuration
-  # https://github.com/ledgerwatch/erigon/blob/0c0dbe5f3a81cf8f16da8e4838312ab80ebe5302/.goreleaser.yml
-  #
-  # Enabling silkworm also breaks the build as it requires dynamically linked libraries.
-  # If we need it in the future, we should consider packaging silkworm and silkworm-go
-  # as depenedencies explicitly.
+  # https://github.com/erigontech/erigon/blob/0a263a3d989f79310d78c3d42c27beef01d5dcb5/wmake.ps1#L415
   tags = [
     "nosqlite"
     "noboltdb"
+
+    # Enabling silkworm also breaks the build as it requires dynamically linked libraries:
+    # > Some binaries contain forbidden references to /build/.
+    #
+    # If we need it in the future, we should consider packaging silkworm and silkworm-go
+    # as depenedencies explicitly.
     "nosilkworm"
   ];
 
@@ -59,15 +53,17 @@ buildGoModule {
     ];
   };
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgram = "${placeholder "out"}/bin/erigon";
+
   meta = {
-    homepage = "https://github.com/ledgerwatch/erigon/";
-    description = "Ethereum node implementation focused on scalability and modularity";
-    license = with lib.licenses; [
-      lgpl3Plus
-      gpl3Plus
-    ];
+    homepage = "https://github.com/erigontech/erigon/";
+    description = "Erigon is an implementation of Ethereum (execution layer with embeddable consensus layer), on the efficiency frontier.";
+    license = lib.licenses.lgpl3;
     maintainers = with lib.maintainers; [
       happysalada
+      pmw
     ];
   };
 }

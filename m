From: "John Soo" <johh.soo@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tpm2-tss: enable darwin builds
Date: Fri, 13 Dec 2024 20:22:06 +0000
Message-ID: <365010.patch.890829e256a3@nixpkgs.nixlore.dev>
In-Reply-To: <365010@nixpkgs.nixlore.dev>
References: <365010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365010/commits/890829e256a36a81292b79356082c22b7c7c3690
X-GitHub-Login: jsoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some features are turned off, but this does allow compiling against
tpm2-tss as a library.
---
 .../libraries/tpm2-tss/default.nix            | 23 +++++++++++++------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/tpm2-tss/default.nix b/pkgs/development/libraries/tpm2-tss/default.nix
index 85bc5a64f0d8..11ffdc374d64 100644
--- a/pkgs/development/libraries/tpm2-tss/default.nix
+++ b/pkgs/development/libraries/tpm2-tss/default.nix
@@ -70,7 +70,7 @@ stdenv.mkDerivation rec {
     # when tests are not run
     ++ lib.optional doInstallCheck cmocka;
 
-  nativeInstallCheckInputs = [
+  nativeInstallCheckInputs = lib.optionals doInstallCheck [
     cmocka
     which
     openssl
@@ -126,10 +126,18 @@ stdenv.mkDerivation rec {
       }' Makefile-test.am
     '';
 
-  configureFlags = lib.optionals doInstallCheck [
-    "--enable-unit"
-    "--enable-integration"
-  ];
+  configureFlags =
+    lib.optionals doInstallCheck [
+      "--enable-unit"
+      "--enable-integration"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # sys/prctl.h required
+      "--disable-tcti-cmd"
+      # uchar.h required
+      "--disable-fapi"
+      "--disable-policy"
+    ];
 
   postInstall = ''
     # Do not install the upstream udev rules, they rely on specific
@@ -138,7 +146,8 @@ stdenv.mkDerivation rec {
   '';
 
   doCheck = false;
-  doInstallCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+  doInstallCheck =
+    stdenv.buildPlatform.canExecute stdenv.hostPlatform && !stdenv.hostPlatform.isDarwin;
   # Since we rewrote the load path in the dynamic loader for the TCTI
   # The various tcti implementation should be placed in their target directory
   # before we could run tests, so we make turn checkPhase into installCheckPhase
@@ -148,7 +157,7 @@ stdenv.mkDerivation rec {
     description = "OSS implementation of the TCG TPM2 Software Stack (TSS2)";
     homepage = "https://github.com/tpm2-software/tpm2-tss";
     license = licenses.bsd2;
-    platforms = platforms.linux;
+    platforms = platforms.unix;
     maintainers = with maintainers; [ baloo ];
   };
 }

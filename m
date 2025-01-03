From: "Arthur Gautier" <arthur.gautier@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tpm2-tss: provide darwin support
Date: Fri, 03 Jan 2025 06:43:52 +0000
Message-ID: <370516.patch.643435c19a9a@nixpkgs.nixlore.dev>
In-Reply-To: <370516@nixpkgs.nixlore.dev>
References: <370516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370516/commits/643435c19a9a1dc222be884849b767a5bbf9804c
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/tpm2-tss/default.nix            | 31 ++++++++++++++-----
 1 file changed, 23 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/libraries/tpm2-tss/default.nix b/pkgs/development/libraries/tpm2-tss/default.nix
index 85bc5a64f0d8..64cdd247636d 100644
--- a/pkgs/development/libraries/tpm2-tss/default.nix
+++ b/pkgs/development/libraries/tpm2-tss/default.nix
@@ -19,6 +19,7 @@
   which,
   libuuid,
   libtpms,
+  util-linux,
 }:
 let
   # Avoid a circular dependency on Linux systems (systemd depends on tpm2-tss,
@@ -68,9 +69,10 @@ stdenv.mkDerivation rec {
     # when unit and/or integration testing is enabled
     # cmocka doesn't build with pkgsStatic, and we don't need it anyway
     # when tests are not run
-    ++ lib.optional doInstallCheck cmocka;
+    ++ lib.optional doInstallCheck cmocka
+    ++ lib.optional stdenv.hostPlatform.isDarwin util-linux;
 
-  nativeInstallCheckInputs = [
+  nativeInstallCheckInputs = lib.optionals (!doInstallCheck) [
     cmocka
     which
     openssl
@@ -126,10 +128,22 @@ stdenv.mkDerivation rec {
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
+      # uses fallocate
+      "--disable-tcti-libtpms"
+      # iproute2 required
+      "--disable-integration"
+    ];
 
   postInstall = ''
     # Do not install the upstream udev rules, they rely on specific
@@ -138,7 +152,8 @@ stdenv.mkDerivation rec {
   '';
 
   doCheck = false;
-  doInstallCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+  doInstallCheck =
+    stdenv.buildPlatform.canExecute stdenv.hostPlatform && !stdenv.hostPlatform.isDarwin;
   # Since we rewrote the load path in the dynamic loader for the TCTI
   # The various tcti implementation should be placed in their target directory
   # before we could run tests, so we make turn checkPhase into installCheckPhase
@@ -148,7 +163,7 @@ stdenv.mkDerivation rec {
     description = "OSS implementation of the TCG TPM2 Software Stack (TSS2)";
     homepage = "https://github.com/tpm2-software/tpm2-tss";
     license = licenses.bsd2;
-    platforms = platforms.linux;
+    platforms = platforms.unix;
     maintainers = with maintainers; [ baloo ];
   };
 }

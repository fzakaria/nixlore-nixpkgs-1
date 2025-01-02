From: "Shawn8901" <shawn8901@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemd: add openssl as explicit buildInput
Date: Thu, 02 Jan 2025 00:28:18 +0000
Message-ID: <370076.patch.52017a425281@nixpkgs.nixlore.dev>
In-Reply-To: <370076@nixpkgs.nixlore.dev>
References: <370076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370076/commits/52017a4252811be8bc53fd6de627f0d0678fd2b6
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/systemd/default.nix | 16 ++++++++++++----
 pkgs/top-level/all-packages.nix            |  2 ++
 2 files changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 2858da955ff6..153a984936c9 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -36,6 +36,7 @@
   audit,
   acl,
   lz4,
+  openssl,
   libgcrypt,
   libgpg-error,
   libidn2,
@@ -108,6 +109,7 @@
   withFido2 ? true,
   # conflicts with the NixOS /etc management
   withFirstboot ? false,
+  withGcrypt ? true,
   withHomed ? !stdenv.hostPlatform.isMusl,
   withHostnamed ? true,
   withHwdb ? true,
@@ -135,6 +137,7 @@
   withNetworkd ? true,
   withNss ? !stdenv.hostPlatform.isMusl,
   withOomd ? true,
+  withOpenSSL ? true,
   withPam ? true,
   withPasswordQuality ? true,
   withPCRE2 ? true,
@@ -178,13 +181,17 @@ assert withImportd -> withCompression;
 assert withCoredump -> withCompression;
 assert withHomed -> withCryptsetup;
 assert withHomed -> withPam;
+assert withHomed -> withOpenSSL;
+assert withFido2 -> withOpenSSL;
+assert withSysupdate -> withOpenSSL;
+assert withImportd -> (withGcrypt || withOpenSSL);
 assert withUkify -> (withEfi && withBootloader);
 assert withRepart -> withCryptsetup;
 assert withBootloader -> withEfi;
 
 let
   wantCurl = withRemote || withImportd;
-  wantGcrypt = withResolved || withImportd;
+
   version = "257.1";
 
   # Use the command below to update `releaseTimestamp` on every (major) version
@@ -362,10 +369,11 @@ stdenv.mkDerivation (finalAttrs: {
       bashInteractive # for patch shebangs
     ]
 
-    ++ lib.optionals wantGcrypt [
+    ++ lib.optionals withGcrypt [
       libgcrypt
       libgpg-error
     ]
+    ++ lib.optionals withOpenSSL [ openssl ]
     ++ lib.optional withTests glib
     ++ lib.optional withAcl acl
     ++ lib.optional withApparmor libapparmor
@@ -503,7 +511,7 @@ stdenv.mkDerivation (finalAttrs: {
 
       # FIDO2
       (lib.mesonEnable "libfido2" withFido2)
-      (lib.mesonEnable "openssl" (withHomed || withFido2 || withSysupdate))
+      (lib.mesonEnable "openssl" withOpenSSL)
 
       # Password Quality
       (lib.mesonEnable "pwquality" withPasswordQuality)
@@ -517,7 +525,7 @@ stdenv.mkDerivation (finalAttrs: {
       (lib.mesonEnable "acl" withAcl)
       (lib.mesonEnable "audit" withAudit)
       (lib.mesonEnable "apparmor" withApparmor)
-      (lib.mesonEnable "gcrypt" wantGcrypt)
+      (lib.mesonEnable "gcrypt" withGcrypt)
       (lib.mesonEnable "importd" withImportd)
       (lib.mesonEnable "homed" withHomed)
       (lib.mesonEnable "polkit" withPolkit)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a7746b831955..25d2a468edee 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12527,6 +12527,7 @@ with pkgs;
     withDocumentation = false;
     withEfi = false;
     withFido2 = false;
+    withGcrypt = false;
     withHostnamed = false;
     withHomed = false;
     withHwdb = false;
@@ -12540,6 +12541,7 @@ with pkgs;
     withNetworkd = false;
     withNss = false;
     withOomd = false;
+    withOpenSSL = false;
     withPCRE2 = false;
     withPam = false;
     withPolkit = false;

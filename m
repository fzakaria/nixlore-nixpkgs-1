From: "Emery Hemingway" <emery@slow.janky.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] udev: select by config.withSystemd and add passthru.features
Date: Fri, 09 May 2025 11:56:05 +0000
Message-ID: <405551.patch.adc5397870be@nixpkgs.nixlore.dev>
In-Reply-To: <405551@nixpkgs.nixlore.dev>
References: <405551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405551/commits/adc5397870be08dadc0d7471a6b32fd831a8139a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a passthru flag to systemd and libudev-zero to indicate to
downstream packages if they are building with or without systemd.
---
 pkgs/by-name/li/libudev-zero/package.nix   | 8 ++++++--
 pkgs/os-specific/linux/systemd/default.nix | 3 +++
 pkgs/top-level/all-packages.nix            | 6 +++++-
 3 files changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libudev-zero/package.nix b/pkgs/by-name/li/libudev-zero/package.nix
index 104c80c498f9..61fa682a394e 100644
--- a/pkgs/by-name/li/libudev-zero/package.nix
+++ b/pkgs/by-name/li/libudev-zero/package.nix
@@ -27,8 +27,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   installTargets = lib.optionals stdenv.hostPlatform.isStatic "install-static";
 
-  passthru.tests = {
-    pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+  passthru = {
+    # Indicate that this is not the systemd udev.
+    features.withSystemd = false;
+    tests = {
+      pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+    };
   };
 
   meta = with lib; {
diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 825ffa4523a9..36f63f9531fa 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -898,6 +898,9 @@ stdenv.mkDerivation (finalAttrs: {
       kbd
       ;
 
+    # Indicate that this is not transitional package.
+    features.withSystemd = true;
+
     # Many TPM2-related units are only installed if this trio of features are
     # enabled. See https://github.com/systemd/systemd/blob/876ee10e0eb4bbb0920bdab7817a9f06cc34910f/units/meson.build#L521
     withTpm2Units = withTpm2Tss && withBootloader && withOpenSSL;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a5ba1e0e5305..ace908643a04 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12076,7 +12076,11 @@ with pkgs;
     withUkify = true;
   };
 
-  udev = if lib.meta.availableOn stdenv.hostPlatform systemdLibs then systemdLibs else libudev-zero;
+  udev =
+    if (lib.meta.availableOn stdenv.hostPlatform systemdLibs) && (config.withSystemd or true) then
+      systemdLibs
+    else
+      libudev-zero;
 
   sysvtools = sysvinit.override {
     withoutInitTools = true;

From: "sanana" <umutinanerdogan@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] gnu-efi: move to by-name/
Date: Mon, 10 Mar 2025 17:33:45 +0000
Message-ID: <388761.patch.819f04e96985@nixpkgs.nixlore.dev>
In-Reply-To: <388761@nixpkgs.nixlore.dev>
References: <388761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388761/commits/819f04e96985d4bd95245f447dce784a724414cb
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnu-efi/package.nix           | 69 +++++++++++++++++++
 .../development/libraries/gnu-efi/default.nix | 69 -------------------
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 69 insertions(+), 73 deletions(-)
 create mode 100644 pkgs/by-name/gn/gnu-efi/package.nix
 delete mode 100644 pkgs/development/libraries/gnu-efi/default.nix

diff --git a/pkgs/by-name/gn/gnu-efi/package.nix b/pkgs/by-name/gn/gnu-efi/package.nix
new file mode 100644
index 000000000000..837cbe3c4188
--- /dev/null
+++ b/pkgs/by-name/gn/gnu-efi/package.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  stdenv,
+  buildPackages,
+  fetchFromGitHub,
+  pciutils,
+  fwupd-efi,
+  ipxe,
+  refind,
+  syslinux,
+}:
+
+assert lib.assertMsg stdenv.hostPlatform.isEfi "gnu-efi may only be built for EFI platforms";
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gnu-efi";
+  version = "4.0.0";
+
+  src = fetchFromGitHub {
+    owner = "ncroxon";
+    repo = "gnu-efi";
+    tag = finalAttrs.version;
+    hash = "sha256-vVtJkAPe5tPDLAFZibnJRC7G7WtOg11JT5QipdO+FIk=";
+  };
+
+  buildInputs = [ pciutils ];
+
+  hardeningDisable = [ "stackprotector" ];
+
+  makeFlags = [
+    "PREFIX=\${out}"
+    "HOSTCC=${buildPackages.stdenv.cc.targetPrefix}cc"
+    "CROSS_COMPILE=${stdenv.cc.targetPrefix}"
+  ];
+
+  postPatch = ''
+    substituteInPlace Make.defaults \
+      --replace "-Werror" ""
+  '';
+
+  passthru.tests = {
+    inherit
+      fwupd-efi
+      ipxe
+      syslinux
+      ;
+  };
+
+  meta = {
+    description = "GNU EFI development toolchain";
+    homepage = "https://github.com/ncroxon/gnu-efi";
+    license = with lib.licenses; [
+      # This is a mess, upstream is aware.
+      # The source for these is Fedora's SPDX identifier for this package.
+      # Fedora also has gpl2Only here, but 4.0.0 doesn't have gpl2Only code.
+      # However, both upstream and Fedora seems to have missed
+      # bsdAxisNoDisclaimerUnmodified and MIT.
+      bsd2
+      bsd2Patent
+      bsd3
+      bsdAxisNoDisclaimerUnmodified
+      bsdOriginal
+      gpl2Plus
+      mit
+    ];
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ ];
+  };
+})
diff --git a/pkgs/development/libraries/gnu-efi/default.nix b/pkgs/development/libraries/gnu-efi/default.nix
deleted file mode 100644
index 837cbe3c4188..000000000000
--- a/pkgs/development/libraries/gnu-efi/default.nix
+++ /dev/null
@@ -1,69 +0,0 @@
-{
-  lib,
-  stdenv,
-  buildPackages,
-  fetchFromGitHub,
-  pciutils,
-  fwupd-efi,
-  ipxe,
-  refind,
-  syslinux,
-}:
-
-assert lib.assertMsg stdenv.hostPlatform.isEfi "gnu-efi may only be built for EFI platforms";
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gnu-efi";
-  version = "4.0.0";
-
-  src = fetchFromGitHub {
-    owner = "ncroxon";
-    repo = "gnu-efi";
-    tag = finalAttrs.version;
-    hash = "sha256-vVtJkAPe5tPDLAFZibnJRC7G7WtOg11JT5QipdO+FIk=";
-  };
-
-  buildInputs = [ pciutils ];
-
-  hardeningDisable = [ "stackprotector" ];
-
-  makeFlags = [
-    "PREFIX=\${out}"
-    "HOSTCC=${buildPackages.stdenv.cc.targetPrefix}cc"
-    "CROSS_COMPILE=${stdenv.cc.targetPrefix}"
-  ];
-
-  postPatch = ''
-    substituteInPlace Make.defaults \
-      --replace "-Werror" ""
-  '';
-
-  passthru.tests = {
-    inherit
-      fwupd-efi
-      ipxe
-      syslinux
-      ;
-  };
-
-  meta = {
-    description = "GNU EFI development toolchain";
-    homepage = "https://github.com/ncroxon/gnu-efi";
-    license = with lib.licenses; [
-      # This is a mess, upstream is aware.
-      # The source for these is Fedora's SPDX identifier for this package.
-      # Fedora also has gpl2Only here, but 4.0.0 doesn't have gpl2Only code.
-      # However, both upstream and Fedora seems to have missed
-      # bsdAxisNoDisclaimerUnmodified and MIT.
-      bsd2
-      bsd2Patent
-      bsd3
-      bsdAxisNoDisclaimerUnmodified
-      bsdOriginal
-      gpl2Plus
-      mit
-    ];
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ ];
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9dcf99c47ce9..6c13fd742be3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9001,10 +9001,6 @@ with pkgs;
 
   qxmpp = qt6Packages.callPackage ../development/libraries/qxmpp { };
 
-  gnu-efi = if stdenv.hostPlatform.isEfi
-              then callPackage ../development/libraries/gnu-efi { }
-            else null;
-
   gnutls = callPackage ../development/libraries/gnutls {
     inherit (darwin.apple_sdk.frameworks) Security;
     util-linux = util-linuxMinimal; # break the cyclic dependency

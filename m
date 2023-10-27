From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.systems.inspect: isEfi -> hasEfi
Date: Fri, 27 Oct 2023 06:26:38 +0000
Message-ID: <263711.patch.2f76cfe3ee08@nixpkgs.nixlore.dev>
In-Reply-To: <263711@nixpkgs.nixlore.dev>
References: <263711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263711/commits/2f76cfe3ee0837847f9cb77fe582af87549b6129
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was never about "is this a UEFI system", but "does it support potentially a UEFI
environment".

Reflected in the rest of the call sites.
---
 doc/stdenv/platform-notes.chapter.md       | 14 ++++++++++++++
 lib/systems/inspect.nix                    |  8 +++++++-
 pkgs/os-specific/linux/systemd/default.nix |  2 +-
 pkgs/top-level/all-packages.nix            |  2 +-
 4 files changed, 23 insertions(+), 3 deletions(-)

diff --git a/doc/stdenv/platform-notes.chapter.md b/doc/stdenv/platform-notes.chapter.md
index b47f5af349b8..874de9a2f912 100644
--- a/doc/stdenv/platform-notes.chapter.md
+++ b/doc/stdenv/platform-notes.chapter.md
@@ -1,5 +1,19 @@
 # Platform Notes {#chap-platform-notes}
 
+## UEFI {#sec-uefi}
+
+Some common issues when packaging software for UEFI environments:
+
+- Not all compilers know about UEFI as a proper target.
+
+  Most software will offer ways to compile UEFI software as it was compiled for the host system (not the UEFI host system) which will either confuse nixpkgs, you, or will be a hack.
+
+  Examples of such software are GNU GRUB (GNU-EFI), systemd-boot (elf2efi) and EDK2 firmware (bespoke build scripts)
+
+- Nixpkgs cannot know if you have UEFI firmware support or not on your platform beyond what is declared to be supported.
+
+  Use `pkgs.stdenv.hostPlatform.hasEfi` to know if it potentially have any form of UEFI support.
+
 ## Darwin (macOS) {#sec-darwin}
 
 Some common issues when packaging software for Darwin:
diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
index 022e459c3945..b6e0ab3756bd 100644
--- a/lib/systems/inspect.nix
+++ b/lib/systems/inspect.nix
@@ -91,13 +91,19 @@ rec {
     isMusl         = with abis; map (a: { abi = a; }) [ musl musleabi musleabihf muslabin32 muslabi64 ];
     isUClibc       = with abis; map (a: { abi = a; }) [ uclibc uclibceabi uclibceabihf ];
 
-    isEfi = [
+    # This is the list of platforms which can potentially have a UEFI firmware
+    # This is helpful to know when to emit UEFI binaries along your software, e.g. for boot or more.
+    hasEfi = [
       { cpu = { family = "arm"; version = "6"; }; }
       { cpu = { family = "arm"; version = "7"; }; }
       { cpu = { family = "arm"; version = "8"; }; }
       { cpu = { family = "riscv"; }; }
       { cpu = { family = "x86"; }; }
     ];
+
+    # This name will soon be used for detection of the UEFI target itself.
+    # Start deprecation of this in NixOS 24.05
+    isEfi = hasEfi;
   };
 
   matchAnyAttrs = patterns:
diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 01054fa7fc6b..d63b6389e7b0 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -94,7 +94,7 @@
 , withCryptsetup ? true
 , withRepart ? true
 , withDocumentation ? true
-, withEfi ? stdenv.hostPlatform.isEfi
+, withEfi ? stdenv.hostPlatform.hasEfi
 , withFido2 ? true
 , withFirstboot ? false # conflicts with the NixOS /etc management
 , withHomed ? !stdenv.hostPlatform.isMusl
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 58b491bad3ef..1601ab188b98 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21796,7 +21796,7 @@ with pkgs;
 
   gnu-config = callPackage ../development/libraries/gnu-config { };
 
-  gnu-efi = if stdenv.hostPlatform.isEfi
+  gnu-efi = if stdenv.hostPlatform.hasEfi
               then callPackage ../development/libraries/gnu-efi { }
             else null;
 

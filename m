From: "Arthur Gautier" <arthur.gautier@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] lanzaboote-uefi-stub: nixfmt
Date: Sat, 02 Nov 2024 04:01:36 +0000
Message-ID: <353052.patch.36ff1bcea7fc@nixpkgs.nixlore.dev>
In-Reply-To: <353052@nixpkgs.nixlore.dev>
References: <353052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353052/commits/36ff1bcea7fcb467cc110e58de56fcd78024b74b
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../uefi/lanzaboote-stub/default.nix           | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/uefi/lanzaboote-stub/default.nix b/pkgs/os-specific/uefi/lanzaboote-stub/default.nix
index 6d9ac13cc527..83d4a61db84e 100644
--- a/pkgs/os-specific/uefi/lanzaboote-stub/default.nix
+++ b/pkgs/os-specific/uefi/lanzaboote-stub/default.nix
@@ -1,4 +1,9 @@
-{ stdenv, rustPlatform, lib, fetchFromGitHub }:
+{
+  stdenv,
+  rustPlatform,
+  lib,
+  fetchFromGitHub,
+}:
 
 rustPlatform.buildRustPackage rec {
   pname = "lanzaboote-stub";
@@ -19,7 +24,10 @@ rustPlatform.buildRustPackage rec {
   RUSTFLAGS = "-Clinker=${stdenv.cc.bintools}/bin/${stdenv.cc.targetPrefix}lld-link -Clinker-flavor=lld-link";
   # Does not support MSVC style options yet (?).
   auditable = false;
-  hardeningDisable = [ "relro" "bindnow" ];
+  hardeningDisable = [
+    "relro"
+    "bindnow"
+  ];
 
   meta = with lib; {
     description = "Lanzaboote UEFI stub for SecureBoot enablement on NixOS systems";
@@ -30,6 +38,10 @@ rustPlatform.buildRustPackage rec {
     # i686: Builtins errors
     # aarch64: compile fine but unable to test on real hardware
     broken = with stdenv.hostPlatform; isi686 || isAarch64;
-    maintainers = with maintainers; [ raitobezarius nikstur blitz ];
+    maintainers = with maintainers; [
+      raitobezarius
+      nikstur
+      blitz
+    ];
   };
 }

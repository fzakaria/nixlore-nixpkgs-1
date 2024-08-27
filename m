From: "Dovydas Kersys" <dovydas@kersys.lt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] box64: add option for apple silicon
Date: Tue, 27 Aug 2024 09:34:12 +0000
Message-ID: <337672.patch.96b4c6a37adf@nixpkgs.nixlore.dev>
In-Reply-To: <337672@nixpkgs.nixlore.dev>
References: <337672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337672/commits/96b4c6a37adf6d079ccb6c7942ba96172001d220
X-GitHub-Login: dxwil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/box64/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/emulators/box64/default.nix b/pkgs/applications/emulators/box64/default.nix
index 5a6e87b0644a..75a74adc0dac 100644
--- a/pkgs/applications/emulators/box64/default.nix
+++ b/pkgs/applications/emulators/box64/default.nix
@@ -8,6 +8,7 @@
   withDynarec ? (
     stdenv.hostPlatform.isAarch64 || stdenv.hostPlatform.isRiscV64 || stdenv.hostPlatform.isLoongArch64
   ),
+  appleSilicon ? false,
   runCommand,
   hello-x86_64,
 }:
@@ -44,6 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
       (lib.cmakeBool "RV64" stdenv.hostPlatform.isRiscV64)
       (lib.cmakeBool "PPC64LE" (stdenv.hostPlatform.isPower64 && stdenv.hostPlatform.isLittleEndian))
       (lib.cmakeBool "LARCH64" stdenv.hostPlatform.isLoongArch64)
+      (lib.cmakeBool "M1" (appleSilicon && stdenv.hostPlatform.isAarch64))
     ]
     ++ lib.optionals stdenv.hostPlatform.isx86_64 [
       # x86_64 has no arch-specific mega-option, manually enable the options that apply to it
@@ -100,6 +102,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       gador
       OPNA2608
+      dxwil
     ];
     mainProgram = "box64";
     platforms = [

From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] direwolf: add versionCheckHook
Date: Sun, 11 May 2025 08:05:13 +0000
Message-ID: <406106.patch.d7fbda50e00b@nixpkgs.nixlore.dev>
In-Reply-To: <406106@nixpkgs.nixlore.dev>
References: <406106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406106/commits/d7fbda50e00b1b34f1ddcd4dee46afcaa62eb206
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/direwolf/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/di/direwolf/package.nix b/pkgs/by-name/di/direwolf/package.nix
index 348a1d65cc41..b25d6eed655f 100644
--- a/pkgs/by-name/di/direwolf/package.nix
+++ b/pkgs/by-name/di/direwolf/package.nix
@@ -16,6 +16,7 @@
   espeak,
   udev,
   udevCheckHook,
+  versionCheckHook,
   nix-update-script,
   extraScripts ? false,
 }:
@@ -59,6 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
       perl
       espeak
     ];
+  nativeInstallCheckInputs = [ versionCheckHook ];
 
   preConfigure = lib.optionals (!extraScripts) ''
     echo "" > scripts/CMakeLists.txt
@@ -85,6 +87,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   doInstallCheck = true;
 
+  versionCheckProgramArg = [ "-u" ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = {

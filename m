From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] u-config-unwrapped: add checks
Date: Wed, 20 Nov 2024 20:12:06 +0000
Message-ID: <357648.patch.357dfac06f98@nixpkgs.nixlore.dev>
In-Reply-To: <357648@nixpkgs.nixlore.dev>
References: <357648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357648/commits/357dfac06f98eaa4a7e6e6bcc11e53ae3dee27b6
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/u-/u-config-unwrapped/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/u-/u-config-unwrapped/package.nix b/pkgs/by-name/u-/u-config-unwrapped/package.nix
index d876159698a5..6761db53b782 100644
--- a/pkgs/by-name/u-/u-config-unwrapped/package.nix
+++ b/pkgs/by-name/u-/u-config-unwrapped/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   installShellFiles,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -49,6 +50,19 @@ stdenv.mkDerivation (finalAttrs: {
       runHook postInstall
     '';
 
+  doCheck = true;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  preCheck = ''
+    foundMakefile=1
+    checkFlagsArray+=(CC=$CC)
+  '';
+
+  versionCheckProgram = "${placeholder "out"}/bin/${finalAttrs.meta.mainProgram}";
+  doInstallCheck = true;
+
   meta = {
     description = "Smaller, simpler, portable pkg-config clone";
     homepage = "https://github.com/skeeto/u-config";

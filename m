From: =?utf-8?q?Arcadio_Rubio_Garc=C3=ADa?= <arcadio@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] minimap2: cleanup and add correct 32-bit ARM flag
Date: Fri, 04 Jul 2025 17:57:54 +0000
Message-ID: <422475.patch.efd27f4846fc@nixpkgs.nixlore.dev>
In-Reply-To: <422475@nixpkgs.nixlore.dev>
References: <422475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422475/commits/efd27f4846fc0c0b5e7a39571bc80b64652627b9
X-GitHub-Login: arcadio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/minimap2/package.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/mi/minimap2/package.nix b/pkgs/by-name/mi/minimap2/package.nix
index ece612e9b74e..863f3be16dae 100644
--- a/pkgs/by-name/mi/minimap2/package.nix
+++ b/pkgs/by-name/mi/minimap2/package.nix
@@ -2,9 +2,9 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  installShellFiles,
+  versionCheckHook,
   zlib,
-  minimap2,
-  testers,
   nix-update-script,
 }:
 
@@ -21,6 +21,8 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ zlib ];
 
+  nativeBuildInputs = [ installShellFiles ];
+
   makeFlags =
     lib.optionals stdenv.hostPlatform.isAarch [ "arm_neon=1" ]
     ++ lib.optionals stdenv.hostPlatform.isAarch64 [ "aarch64=1" ];
@@ -28,14 +30,13 @@ stdenv.mkDerivation rec {
   installPhase = ''
     runHook preInstall
     install -m755 -Dt $out/bin minimap2
-    install -m644 -Dt $out/share/man/man1 minimap2.1
+    installManPage minimap2.1
     runHook postInstall
   '';
 
-  passthru.tests.version = testers.testVersion {
-    package = minimap2;
-    command = "minimap2 --version";
-  };
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
 
   passthru.updateScript = nix-update-script { };
 
